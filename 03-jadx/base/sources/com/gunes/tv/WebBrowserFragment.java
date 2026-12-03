package com.gunes.tv;

import android.app.UiModeManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.compose.runtime.GapComposerKt;
import androidx.compose.runtime.composer.linkbuffer.GroupFlagsKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.Insets;
import androidx.core.view.InputDeviceCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.exoplayer.audio.SilenceSkippingAudioProcessor;
import androidx.media3.exoplayer.dash.DashMediaSource;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.net.URI;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.KotlinNothingValueException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowCollector;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoRuntime;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoSessionSettings;
import org.mozilla.geckoview.GeckoView;
import org.mozilla.geckoview.MediaSession;
import org.mozilla.geckoview.ScreenLength;
import org.mozilla.geckoview.WebExtension;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: WebBrowserFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0090\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\t\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0002\b\u000f\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0002\b\u001e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b/\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0016\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010%\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0018\u0002\n\u0002\b\u000e*\u0002Ç\u0001\b\u0007\u0018\u0000 «\u00032\u00020\u0001:\u000e«\u0003¬\u0003\u00ad\u0003®\u0003¯\u0003°\u0003±\u0003B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010Õ\u0001\u001a\u00020\u00052\t\u0010Ö\u0001\u001a\u0004\u0018\u00010\u00052\b\u0010×\u0001\u001a\u00030\u0091\u0001H\u0002J\u0014\u0010Ø\u0001\u001a\u00020\u00052\t\u0010Ö\u0001\u001a\u0004\u0018\u00010\u0005H\u0002J\n\u0010Ú\u0001\u001a\u00030\u0091\u0001H\u0002J\u0015\u0010Û\u0001\u001a\u00020c2\n\b\u0002\u0010Ü\u0001\u001a\u00030\u0091\u0001H\u0002J\u0015\u0010Ý\u0001\u001a\u00020c2\n\b\u0002\u0010Þ\u0001\u001a\u00030\u0091\u0001H\u0002J\u0013\u0010ß\u0001\u001a\u00020c2\n\b\u0002\u0010Ü\u0001\u001a\u00030\u0091\u0001J\u0013\u0010ä\u0001\u001a\u00030\u0091\u00012\u0007\u0010å\u0001\u001a\u00020\u0005H\u0002J\u0013\u0010æ\u0001\u001a\u00030\u0091\u00012\u0007\u0010Ö\u0001\u001a\u00020\u0005H\u0002J\u0012\u0010ç\u0001\u001a\u00020\u00052\u0007\u0010Ö\u0001\u001a\u00020\u0005H\u0002J\u0014\u0010è\u0001\u001a\u00020\u00052\t\u0010é\u0001\u001a\u0004\u0018\u00010\u0005H\u0002J\u0014\u0010ê\u0001\u001a\u00020\u00052\t\u0010é\u0001\u001a\u0004\u0018\u00010\u0005H\u0002J\u0015\u0010ë\u0001\u001a\u00030\u0091\u00012\t\u0010é\u0001\u001a\u0004\u0018\u00010\u0005H\u0002J'\u0010ì\u0001\u001a\u00020c2\u0007\u0010í\u0001\u001a\u00020w2\u0007\u0010î\u0001\u001a\u00020\u00052\n\b\u0002\u0010ï\u0001\u001a\u00030\u0091\u0001H\u0002J%\u0010ð\u0001\u001a\u00030\u0091\u00012\u0007\u0010í\u0001\u001a\u00020w2\u0007\u0010ñ\u0001\u001a\u00020\u00052\u0007\u0010ò\u0001\u001a\u00020\u0005H\u0002J\u0013\u0010ó\u0001\u001a\u00020c2\b\u0010ô\u0001\u001a\u00030á\u0001H\u0002J:\u0010õ\u0001\u001a\u00020c2\b\u0010ö\u0001\u001a\u00030·\u00012\b\u0010÷\u0001\u001a\u00030·\u00012\b\u0010ø\u0001\u001a\u00030·\u00012\b\u0010ù\u0001\u001a\u00030·\u00012\u0007\u0010ú\u0001\u001a\u00020\u0005H\u0002J\u001d\u0010û\u0001\u001a\u0004\u0018\u00010w2\u0007\u0010ü\u0001\u001a\u00020\u00052\u0007\u0010ý\u0001\u001a\u00020\u0005H\u0002J-\u0010þ\u0001\u001a\u0004\u0018\u00010\u00072\b\u0010ÿ\u0001\u001a\u00030\u0080\u00022\n\u0010\u0081\u0002\u001a\u0005\u0018\u00010\u0082\u00022\n\u0010\u0083\u0002\u001a\u0005\u0018\u00010\u0084\u0002H\u0016J\u001e\u0010\u0085\u0002\u001a\u00020c2\u0007\u0010\u0086\u0002\u001a\u00020\u00072\n\u0010\u0083\u0002\u001a\u0005\u0018\u00010\u0084\u0002H\u0016J\u0012\u0010\u0087\u0002\u001a\u00020c2\u0007\u0010\u0088\u0002\u001a\u00020\u0007H\u0002J9\u0010\u0089\u0002\u001a\u00020w2\t\b\u0002\u0010Ö\u0001\u001a\u00020\u00052\n\b\u0002\u0010\u008a\u0002\u001a\u00030\u0091\u00012\n\b\u0002\u0010\u008b\u0002\u001a\u00030\u0091\u00012\u000b\b\u0002\u0010\u008c\u0002\u001a\u0004\u0018\u00010\u0005H\u0002J\u0015\u0010\u008d\u0002\u001a\u00030\u0091\u00012\t\u0010í\u0001\u001a\u0004\u0018\u00010wH\u0002J \u0010\u008e\u0002\u001a\u00030\u0091\u00012\t\u0010\u008f\u0002\u001a\u0004\u0018\u00010\u00072\t\u0010\u0090\u0002\u001a\u0004\u0018\u00010\u0007H\u0002J\u001b\u0010\u0091\u0002\u001a\u00020c2\u0007\u0010í\u0001\u001a\u00020w2\u0007\u0010ú\u0001\u001a\u00020\u0005H\u0002J\u0012\u0010\u0092\u0002\u001a\u00020c2\u0007\u0010í\u0001\u001a\u00020wH\u0002J\n\u0010\u0093\u0002\u001a\u00030\u0091\u0001H\u0002J\n\u0010\u0094\u0002\u001a\u00030\u0091\u0001H\u0002J\n\u0010\u0095\u0002\u001a\u00030\u0091\u0001H\u0002J\t\u0010\u0096\u0002\u001a\u00020cH\u0002J\u0014\u0010\u0097\u0002\u001a\u00020c2\t\u0010í\u0001\u001a\u0004\u0018\u00010wH\u0002J\u0010\u0010\u0098\u0002\u001a\u00020c2\u0007\u0010Ö\u0001\u001a\u00020\u0005J\t\u0010\u0099\u0002\u001a\u00020\u0005H\u0002J(\u0010\u009a\u0002\u001a\u00020c2\u0007\u0010í\u0001\u001a\u00020w2\u0007\u0010é\u0001\u001a\u00020\u00052\u000b\b\u0002\u0010\u009b\u0002\u001a\u0004\u0018\u00010\u0005H\u0002J\u0012\u0010\u009c\u0002\u001a\u00020c2\u0007\u0010\u009d\u0002\u001a\u00020yH\u0002J\u0012\u0010\u009e\u0002\u001a\u00020c2\u0007\u0010\u009d\u0002\u001a\u00020yH\u0002J\t\u0010\u009f\u0002\u001a\u00020cH\u0002J\u001c\u0010 \u0002\u001a\u00030\u0091\u00012\u0007\u0010¡\u0002\u001a\u00020\u00052\u0007\u0010¢\u0002\u001a\u00020\u0005H\u0002J\t\u0010£\u0002\u001a\u00020cH\u0002J\t\u0010¤\u0002\u001a\u00020cH\u0002J\u0011\u0010¥\u0002\u001a\u00020c2\b\u0010¦\u0002\u001a\u00030\u0091\u0001J \u0010§\u0002\u001a\u00020c2\f\b\u0002\u0010¦\u0002\u001a\u0005\u0018\u00010\u0091\u0001H\u0000¢\u0006\u0006\b¨\u0002\u0010©\u0002J&\u0010ª\u0002\u001a\u00020c2\t\u0010í\u0001\u001a\u0004\u0018\u00010w2\u0007\u0010«\u0002\u001a\u00020y2\u0007\u0010¬\u0002\u001a\u00020yH\u0002J\u001d\u0010\u00ad\u0002\u001a\u00020c2\b\u0010®\u0002\u001a\u00030·\u00012\b\u0010¯\u0002\u001a\u00030·\u0001H\u0002J\u0013\u0010°\u0002\u001a\u00030\u0091\u00012\u0007\u0010±\u0002\u001a\u00020yH\u0002J\u001c\u0010²\u0002\u001a\u00020c2\b\u0010³\u0002\u001a\u00030´\u00022\u0007\u0010í\u0001\u001a\u00020wH\u0002J\t\u0010µ\u0002\u001a\u00020cH\u0002J\t\u0010¸\u0002\u001a\u00020cH\u0002J\t\u0010»\u0002\u001a\u00020cH\u0002J\t\u0010¼\u0002\u001a\u00020cH\u0002J\u0010\u0010½\u0002\u001a\u00020c2\u0007\u0010¾\u0002\u001a\u00020\u0005J\t\u0010¿\u0002\u001a\u00020cH\u0002J\u0013\u0010À\u0002\u001a\u00020c2\b\u0010\u008b\u0002\u001a\u00030\u0091\u0001H\u0002J\t\u0010Á\u0002\u001a\u00020cH\u0002J\t\u0010Â\u0002\u001a\u00020cH\u0002J\u0014\u0010Ã\u0002\u001a\u00020c2\t\u0010Ö\u0001\u001a\u0004\u0018\u00010\u0005H\u0002J\t\u0010Ä\u0002\u001a\u00020cH\u0002J\t\u0010Å\u0002\u001a\u00020cH\u0002J\t\u0010Æ\u0002\u001a\u00020cH\u0002J\u0013\u0010Ç\u0002\u001a\u00020c2\b\u0010È\u0002\u001a\u00030É\u0002H\u0002J\u0015\u0010Ê\u0002\u001a\u00020c2\n\u0010Ë\u0002\u001a\u0005\u0018\u00010É\u0002H\u0002J\t\u0010Ì\u0002\u001a\u00020cH\u0002J\t\u0010Í\u0002\u001a\u00020cH\u0002J\u0012\u0010Î\u0002\u001a\u00020c2\u0007\u0010Ï\u0002\u001a\u00020\u0005H\u0002J\t\u0010Ð\u0002\u001a\u00020cH\u0002J\u0012\u0010Ñ\u0002\u001a\u00030\u0091\u00012\b\u0010Ò\u0002\u001a\u00030Ó\u0002J\t\u0010Ô\u0002\u001a\u00020cH\u0003J]\u0010Õ\u0002\u001a\u00020c2\u0007\u0010Ö\u0001\u001a\u00020\u00052\u0012\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u0007\u0010Ö\u0002\u001a\u00020\u00052\t\b\u0002\u0010×\u0002\u001a\u00020y2\t\b\u0002\u0010Ø\u0002\u001a\u00020\u00052\t\b\u0002\u0010Ù\u0002\u001a\u00020\u00052\u000b\b\u0002\u0010Ú\u0002\u001a\u0004\u0018\u00010wH\u0002J1\u0010Û\u0002\u001a\u00020c2\u0007\u0010é\u0001\u001a\u00020\u00052\u0007\u0010Ü\u0002\u001a\u00020\u00052\u0007\u0010Ý\u0002\u001a\u00020\u00052\u000b\b\u0002\u0010Ú\u0002\u001a\u0004\u0018\u00010wH\u0002J1\u0010Þ\u0002\u001a\u00020c2\u0007\u0010Ö\u0001\u001a\u00020\u00052\u0007\u0010ß\u0002\u001a\u00020\u00052\u0007\u0010à\u0002\u001a\u00020\u00052\u000b\b\u0002\u0010Ú\u0002\u001a\u0004\u0018\u00010wH\u0002J\u001c\u0010á\u0002\u001a\u00030\u0091\u00012\u0007\u0010â\u0002\u001a\u00020\u00052\u0007\u0010ã\u0002\u001a\u00020\u0005H\u0002J\u001b\u0010ä\u0002\u001a\u00020y2\u0007\u0010â\u0002\u001a\u00020\u00052\u0007\u0010ã\u0002\u001a\u00020\u0005H\u0002J\u0014\u0010å\u0002\u001a\u0004\u0018\u00010\u00052\u0007\u0010Ö\u0001\u001a\u00020\u0005H\u0002J@\u0010æ\u0002\u001a\u00020c2\u0007\u0010å\u0001\u001a\u00020\u00052\u000b\b\u0002\u0010ç\u0002\u001a\u0004\u0018\u00010\u00052\u000b\b\u0002\u0010è\u0002\u001a\u0004\u0018\u00010\u00052\u0012\b\u0002\u0010é\u0002\u001a\u000b\u0012\u0005\u0012\u00030ê\u0002\u0018\u00010^H\u0002J\t\u0010ë\u0002\u001a\u00020cH\u0002J\u0014\u0010ì\u0002\u001a\u00030¥\u00012\b\u0010í\u0002\u001a\u00030\u0083\u0001H\u0002J\u001c\u0010î\u0002\u001a\u0005\u0018\u00010\u0083\u00012\u000e\u0010ï\u0002\u001a\t\u0012\u0005\u0012\u00030\u0083\u00010^H\u0002J\u0016\u0010ð\u0002\u001a\u00030\u0091\u00012\n\u0010í\u0002\u001a\u0005\u0018\u00010\u0083\u0001H\u0002J\u0014\u0010ñ\u0002\u001a\u00020c2\t\u0010í\u0001\u001a\u0004\u0018\u00010wH\u0002JI\u0010ò\u0002\u001a\u000f\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050ó\u00022\u0013\u0010ô\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u0013\u0010õ\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u0007\u0010ö\u0002\u001a\u00020\u0005H\u0002J\u0016\u0010÷\u0002\u001a\u00030\u0091\u00012\n\u0010ø\u0002\u001a\u0005\u0018\u00010ù\u0002H\u0002J\u001c\u0010ú\u0002\u001a\u0005\u0018\u00010ù\u00022\u0007\u0010û\u0002\u001a\u00020\u0005H\u0082@¢\u0006\u0003\u0010ü\u0002J2\u0010ý\u0002\u001a\u00020c2\u0007\u0010â\u0002\u001a\u00020\u00052\u0007\u0010ö\u0002\u001a\u00020\u00052\u0015\b\u0002\u0010õ\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\H\u0002J\u0014\u0010þ\u0002\u001a\u00030\u0091\u00012\b\u0010í\u0002\u001a\u00030\u0083\u0001H\u0002J\t\u0010\u0080\u0003\u001a\u00020cH\u0002J\t\u0010\u0081\u0003\u001a\u00020cH\u0002J?\u0010\u0082\u0003\u001a\u00020c2\u0007\u0010é\u0001\u001a\u00020\u00052\u0007\u0010Ï\u0002\u001a\u00020\u00052\u0012\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u000e\b\u0002\u0010`\u001a\b\u0012\u0004\u0012\u00020_0^H\u0002J1\u0010\u0083\u0003\u001a\u00020c2\u0007\u0010â\u0002\u001a\u00020\u00052\u0007\u0010ç\u0002\u001a\u00020\u00052\u0014\b\u0002\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\H\u0002J\t\u0010\u0084\u0003\u001a\u00020cH\u0002J\u001c\u0010\u0085\u0003\u001a\u00020c2\u0007\u0010ç\u0002\u001a\u00020\u00052\b\u0010\u0086\u0003\u001a\u00030\u0087\u0003H\u0002J\t\u0010\u0088\u0003\u001a\u00020cH\u0002J\t\u0010\u0089\u0003\u001a\u00020cH\u0002J\t\u0010\u008a\u0003\u001a\u00020cH\u0002J\u0013\u0010\u008b\u0003\u001a\u00030\u0091\u00012\u0007\u0010Ö\u0001\u001a\u00020\u0005H\u0002J?\u0010\u008c\u0003\u001a\u00020c2\u0007\u0010é\u0001\u001a\u00020\u00052\u0007\u0010Ï\u0002\u001a\u00020\u00052\u0012\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u000e\b\u0002\u0010`\u001a\b\u0012\u0004\u0012\u00020_0^H\u0002J\u001f\u0010\u008d\u0003\u001a\u00020c2\u0007\u0010\u008e\u0003\u001a\u00020\u00052\u000b\b\u0002\u0010Ï\u0002\u001a\u0004\u0018\u00010\u0005H\u0002J\u0013\u0010\u008f\u0003\u001a\u00020c2\b\u0010\u0090\u0003\u001a\u00030\u0091\u0003H\u0002J\u0012\u0010\u0092\u0003\u001a\u00020\u00052\u0007\u0010\u0093\u0003\u001a\u00020\u0005H\u0002JL\u0010\u0094\u0003\u001a\u00020c2\u0007\u0010\u0095\u0003\u001a\u00020\u00052\u0007\u0010ç\u0002\u001a\u00020\u00052\u0012\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u000e\b\u0002\u0010`\u001a\b\u0012\u0004\u0012\u00020_0^2\u000b\b\u0002\u0010Ù\u0002\u001a\u0004\u0018\u00010aH\u0002J1\u0010\u0096\u0003\u001a\u00020c2\u0007\u0010â\u0002\u001a\u00020\u00052\u0007\u0010ç\u0002\u001a\u00020\u00052\u0014\b\u0002\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\H\u0002J\u001e\u0010\u0097\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\2\u0007\u0010û\u0002\u001a\u00020\u0005H\u0002J\t\u0010\u0098\u0003\u001a\u00020cH\u0016J\t\u0010\u0099\u0003\u001a\u00020cH\u0016J\u0013\u0010\u009a\u0003\u001a\u00020c2\b\u0010\u009b\u0003\u001a\u00030\u0091\u0001H\u0016J\t\u0010\u009c\u0003\u001a\u00020cH\u0016J\t\u0010\u009d\u0003\u001a\u00020cH\u0002J\u0013\u0010\u009e\u0003\u001a\u00030\u0091\u00012\u0007\u0010\u009f\u0003\u001a\u00020\u0005H\u0002J\u0013\u0010 \u0003\u001a\u00030\u0091\u00012\u0007\u0010\u009f\u0003\u001a\u00020\u0005H\u0002J\u0012\u0010¡\u0003\u001a\u00020c2\u0007\u0010\u0086\u0002\u001a\u00020\u0007H\u0002J\u0013\u0010¢\u0003\u001a\u00020c2\b\u0010£\u0003\u001a\u00030¤\u0003H\u0016J\u0013\u0010¥\u0003\u001a\u00020c2\b\u0010¦\u0003\u001a\u00030\u0091\u0001H\u0002J\t\u0010§\u0003\u001a\u00020cH\u0002J\t\u0010¨\u0003\u001a\u00020cH\u0002J\u0013\u0010ª\u0003\u001a\u00030\u0091\u00012\u0007\u0010Ö\u0001\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020'X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020 X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\tX\u0082.¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u000207X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u000207X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u000207X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020$X\u0082.¢\u0006\u0002\n\u0000R\u0014\u0010H\u001a\b\u0012\u0004\u0012\u00020\u00050IX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010J\u001a\u0004\u0018\u00010KX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020\tX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020\"X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020PX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010Q\u001a\u00020RX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020TX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010U\u001a\u00020VX\u0082.¢\u0006\u0002\n\u0000R\u0088\u0001\u0010W\u001ap\u0012\u0013\u0012\u00110\u0005¢\u0006\f\bY\u0012\b\bZ\u0012\u0004\b\b([\u0012\u001f\u0012\u001d\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\\¢\u0006\f\bY\u0012\b\bZ\u0012\u0004\b\b(]\u0012\u0019\u0012\u0017\u0012\u0004\u0012\u00020_0^¢\u0006\f\bY\u0012\b\bZ\u0012\u0004\b\b(`\u0012\u0013\u0012\u00110a¢\u0006\f\bY\u0012\b\bZ\u0012\u0004\b\b(b\u0012\u0004\u0012\u00020c\u0018\u00010XX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bd\u0010e\"\u0004\bf\u0010gR7\u0010h\u001a\u001f\u0012\u0013\u0012\u00110_¢\u0006\f\bY\u0012\b\bZ\u0012\u0004\b\b(j\u0012\u0004\u0012\u00020c\u0018\u00010iX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bk\u0010l\"\u0004\bm\u0010nR\"\u0010o\u001a\n\u0012\u0004\u0012\u00020c\u0018\u00010pX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bq\u0010r\"\u0004\bs\u0010tR\u0014\u0010u\u001a\b\u0012\u0004\u0012\u00020w0vX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010x\u001a\u00020yX\u0082\u000e¢\u0006\u0002\n\u0000R\u0013\u0010z\u001a\u0004\u0018\u00010w8F¢\u0006\u0006\u001a\u0004\b{\u0010|R\u0014\u0010}\u001a\u0004\u0018\u00010~8F¢\u0006\u0007\u001a\u0005\b\u007f\u0010\u0080\u0001R\u0017\u0010\u0081\u0001\u001a\n\u0012\u0005\u0012\u00030\u0083\u00010\u0082\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u001f\u0010\u0084\u0001\u001a\n\u0012\u0005\u0012\u00030\u0083\u00010\u0082\u00018BX\u0082\u0004¢\u0006\b\u001a\u0006\b\u0085\u0001\u0010\u0086\u0001R\u0016\u0010\u0087\u0001\u001a\t\u0012\u0004\u0012\u00020_0\u0082\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\u0088\u0001\u001a\t\u0012\u0004\u0012\u00020_0\u0082\u00018BX\u0082\u0004¢\u0006\b\u001a\u0006\b\u0089\u0001\u0010\u0086\u0001R.\u0010\u008b\u0001\u001a\u0004\u0018\u00010\u00052\t\u0010\u008a\u0001\u001a\u0004\u0018\u00010\u00058B@BX\u0082\u000e¢\u0006\u0010\u001a\u0006\b\u008c\u0001\u0010\u008d\u0001\"\u0006\b\u008e\u0001\u0010\u008f\u0001R\u000f\u0010\u0090\u0001\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R,\u0010\u0092\u0001\u001a\u00030\u0091\u00012\b\u0010\u008a\u0001\u001a\u00030\u0091\u00018B@BX\u0082\u000e¢\u0006\u0010\u001a\u0006\b\u0092\u0001\u0010\u0093\u0001\"\u0006\b\u0094\u0001\u0010\u0095\u0001R\u0010\u0010\u0096\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R \u0010\u0097\u0001\u001a\u00030\u0091\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b\u0098\u0001\u0010\u0093\u0001\"\u0006\b\u0099\u0001\u0010\u0095\u0001R\u0010\u0010\u009a\u0001\u001a\u00030\u009b\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u009c\u0001\u001a\u00030\u0091\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b\u009d\u0001\u0010\u0093\u0001\"\u0006\b\u009e\u0001\u0010\u0095\u0001R\u001f\u0010\u009f\u0001\u001a\u00020\u0005X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b \u0001\u0010\u008d\u0001\"\u0006\b¡\u0001\u0010\u008f\u0001R\u0011\u0010¢\u0001\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010£\u0001\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010¤\u0001\u001a\u00030¥\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u000f\u0010¦\u0001\u001a\u00020yX\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010§\u0001\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010¨\u0001\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010©\u0001\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010ª\u0001\u001a\u0004\u0018\u00010yX\u0082\u000e¢\u0006\u0005\n\u0003\u0010«\u0001R\u0014\u0010¬\u0001\u001a\u0004\u0018\u00010yX\u0082\u000e¢\u0006\u0005\n\u0003\u0010«\u0001R\u0010\u0010\u00ad\u0001\u001a\u00030\u009b\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010®\u0001\u001a\u0005\u0018\u00010¯\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010°\u0001\u001a\u00030±\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000f\u0010²\u0001\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R \u0010³\u0001\u001a\u00030\u0091\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b´\u0001\u0010\u0093\u0001\"\u0006\bµ\u0001\u0010\u0095\u0001R\u0010\u0010¶\u0001\u001a\u00030·\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010¸\u0001\u001a\u00030·\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010¹\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010º\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010»\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010¼\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010½\u0001\u001a\u00030·\u0001X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010¾\u0001\u001a\u00030·\u0001X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010¿\u0001\u001a\u00030·\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010À\u0001\u001a\u00030¥\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Á\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Â\u0001\u001a\u00030¥\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Ã\u0001\u001a\u00030¥\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Ä\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Å\u0001\u001a\u00030±\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u0013\u0010Æ\u0001\u001a\u00030Ç\u0001X\u0082\u0004¢\u0006\u0005\n\u0003\u0010È\u0001R\u000f\u0010É\u0001\u001a\u00020KX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010Ê\u0001\u001a\u0005\u0018\u00010Ë\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Ì\u0001\u001a\u00030¥\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Í\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010Î\u0001\u001a\u00030¥\u0001X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010Ï\u0001\u001a\u00030±\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000f\u0010Ð\u0001\u001a\u00020KX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010Ñ\u0001\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\u0010\n\u0006\bÓ\u0001\u0010Ô\u0001\u001a\u0006\bÒ\u0001\u0010\u008d\u0001R\u0010\u0010Ù\u0001\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010à\u0001\u001a\u000f\u0012\u0005\u0012\u00030á\u0001\u0012\u0004\u0012\u00020c0iX\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010â\u0001\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010ã\u0001\u001a\u00030¥\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010¶\u0002\u001a\u0005\u0018\u00010·\u0002X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010¹\u0002\u001a\u0005\u0018\u00010º\u0002X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010ÿ\u0002\u001a\u00030\u0091\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u0015\u0010©\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050^X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006²\u0003"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "TAG", "", "topBarLayout", "Landroid/view/View;", "layoutWebViewContainer", "Landroid/widget/FrameLayout;", "etUrl", "Landroid/widget/EditText;", "btnClearUrl", "Landroid/widget/ImageButton;", "btnGo", "btnBack", "btnForward", "btnRefresh", "btnHome", "btnBookmark", "btnBookmarksList", "btnHistory", "btnDesktopToggle", "btnBrowserZoom", "Landroid/widget/TextView;", "btnBrowserFullscreen", "btnExitFullscreen", "btnQuickActions", "btnAdBlock", "btnIncognito", "tvIncognitoBadge", "layoutShortcutChips", "Landroid/widget/LinearLayout;", "btnAddShortcutChip", "Landroid/widget/Button;", "progressBar", "Landroid/widget/ProgressBar;", "layoutTabBarRow", "scrollBrowserTabs", "Landroid/widget/HorizontalScrollView;", "layoutBrowserTabs", "btnAddBrowserTab", "layoutBtnBrowserTabs", "tvBrowserTabCount", "layoutTopBarSingleRow", "layoutTopBarPortraitRow", "slotUrlBarLandscape", "slotUrlBarPortrait", "layoutNavButtons", "layoutActionButtons", "layoutPortraitButtonsHost", "layoutUrlBarContainer", "btnBrowserMouse", "layoutMouseOverlay", "ivMouseCursor", "Landroid/widget/ImageView;", "layoutMouseHud", "btnPlayInPlayer", "layoutPlayInFab", "dividerFabDownload", "btnDownloadInFab", "ivPlayIcon", "tvPlayButtonText", "tvDetectedBadge", "layoutBrowserDownloadStrip", "layoutBrowserDownloadInfo", "ivBrowserDownloadIcon", "tvBrowserDownloadTitle", "tvBrowserDownloadStats", "btnBrowserDownloadAction", "btnBrowserDownloadCancel", "pbBrowserDownload", "dismissedDownloadBannerKeys", "", "downloadStripAutoHideRunnable", "Ljava/lang/Runnable;", "layoutExtractingOverlay", "tvExtractingSubtitle", "btnCancelExtract", "bookmarkManager", "Lcom/gunes/tv/BrowserBookmarkManager;", "historyManager", "Lcom/gunes/tv/BrowserHistoryManager;", "shortcutsManager", "Lcom/gunes/tv/BrowserShortcutsManager;", "adBlockManager", "Lcom/gunes/tv/BrowserAdBlockManager;", "onAutoDispatchStreamResolved", "Lkotlin/Function4;", "Lkotlin/ParameterName;", "name", "streamUrl", "", "headers", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "subtitles", "Lcom/gunes/tv/MediaSourceType;", "format", "", "getOnAutoDispatchStreamResolved", "()Lkotlin/jvm/functions/Function4;", "setOnAutoDispatchStreamResolved", "(Lkotlin/jvm/functions/Function4;)V", "onAutoDispatchSubtitleFound", "Lkotlin/Function1;", MediaTrack.ROLE_SUBTITLE, "getOnAutoDispatchSubtitleFound", "()Lkotlin/jvm/functions/Function1;", "setOnAutoDispatchSubtitleFound", "(Lkotlin/jvm/functions/Function1;)V", "onAutoDispatchCanceled", "Lkotlin/Function0;", "getOnAutoDispatchCanceled", "()Lkotlin/jvm/functions/Function0;", "setOnAutoDispatchCanceled", "(Lkotlin/jvm/functions/Function0;)V", "tabs", "", "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;", "activeTabIndex", "", "currentTab", "getCurrentTab", "()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;", "activeWebView", "Lorg/mozilla/geckoview/GeckoView;", "getActiveWebView", "()Lorg/mozilla/geckoview/GeckoView;", "fallbackSniffedVideos", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;", "sniffedVideoUrls", "getSniffedVideoUrls", "()Ljava/util/concurrent/CopyOnWriteArrayList;", "fallbackSniffedSubtitles", "sniffedSubtitles", "getSniffedSubtitles", "value", "detectedPlayerIframeUrl", "getDetectedPlayerIframeUrl", "()Ljava/lang/String;", "setDetectedPlayerIframeUrl", "(Ljava/lang/String;)V", "currentPageUrl", "", "isDesktopMode", "()Z", "setDesktopMode", "(Z)V", "isIncognitoMode", "isAutoDispatchMode", "isAutoDispatchMode$app_release", "setAutoDispatchMode$app_release", "autoDispatchExtractorAcquired", "Ljava/util/concurrent/atomic/AtomicBoolean;", "bypassNativeResolvers", "getBypassNativeResolvers$app_release", "setBypassNativeResolvers$app_release", "browserOrigin", "getBrowserOrigin$app_release", "setBrowserOrigin$app_release", "autoDispatchMovieTitle", "autoDispatchPosterUrl", "autoDispatchStartPositionMs", "", "autoDispatchVodSourceId", "autoDispatchVodStreamId", "autoDispatchTmdbId", "autoDispatchImdbId", "autoDispatchSeason", "Ljava/lang/Integer;", "autoDispatchEpisode", "isAutoplayDispatched", "autoDispatchJob", "Lkotlinx/coroutines/Job;", "mainHandler", "Landroid/os/Handler;", "tvExtractingTitle", "isMouseModeActive", "isMouseModeActive$app_release", "setMouseModeActive$app_release", "cursorX", "", "cursorY", "isUpPressed", "isDownPressed", "isLeftPressed", "isRightPressed", "MIN_MOUSE_SPEED", "MAX_MOUSE_SPEED", "mouseSpeed", "pressStartTime", "isOkPressed", "lastDownTime", "lastBrowserBackPressTime", "isFullScreenWebMode", "mouseTickerHandler", "mouseTickerRunnable", "com/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1", "Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;", "hideHudRunnable", "activeExtractor", "Lcom/gunes/tv/IframeVideoExtractor;", "okDownTimestamp", "isLongOkTriggered", "LONG_PRESS_THRESHOLD_MS", "longOkHandler", "longOkRunnable", "mobileUserAgent", "getMobileUserAgent", "mobileUserAgent$delegate", "Lkotlin/Lazy;", "getEffectiveUserAgent", ImagesContract.URL, "isDesktopTab", "getDisplayUrl", "isUrlEditModeActive", "isTvBrowserMode", "enterUrlEditMode", "clear", "exitUrlEditMode", "hideIme", "focusUrlInput", "extensionListener", "Lorg/json/JSONObject;", "lastInterceptedYouTubeId", "lastInterceptedYouTubeTs", "shouldInterceptYouTubeIdNow", "videoId", "isYouTubeWebUrl", "toLightweightYouTubeUrl", "normalizePageComparisonUrl", "rawUrl", "normalizeUrlPathKey", "isEmbedOrPlayerUrl", "resetTabMediaState", "tab", "newUrl", "resetExtensionSession", "isStaleEventFromOtherPage", "eventPageUrl", "eventOriginOrIframeUrl", "handleGhostExtensionEvent", "json", "dispatchHardwareTapOnBrowserGeckoView", "cssX", "cssY", "viewportW", "viewportH", "reason", "findMatchingTab", "docUrl", "originUrl", "onCreateView", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "view", "initViews", "root", "createNewTab", "selectNewTab", "isDesktop", "initialReferer", "isTabPageInteractive", "isViewDescendantOf", "child", "ancestor", "handleTabProcessTermination", "recoverTabSession", "isDownloadStripVisible", "isDownloadStripFocused", "requestDownloadStripFocus", "focusTopBarSafe", "requestSafeInitialTabFocus", "loadUrlFromHub", "getLocalizedHomeUrl", "loadUrlInTab", "refererUrl", "switchToTab", FirebaseAnalytics.Param.INDEX, "closeTab", "renderTabs", "isSameDomain", "host1", "host2", "showQuickActionDialog", "showZoomLevelDialog", "toggleFullScreenWebMode", "enable", "toggleMouseMode", "toggleMouseMode$app_release", "(Ljava/lang/Boolean;)V", "scrollGeckoBy", "dxPx", "dyPx", "updateCursorPosition", "dx", "dy", "dispatchMouseClick", "action", "configureGeckoSession", "session", "Lorg/mozilla/geckoview/GeckoSession;", "setupListeners", "browserBackCallback", "Landroidx/activity/OnBackPressedCallback;", "setupBackPressHandler", "cancelAutoDispatchDialog", "Landroidx/appcompat/app/AlertDialog;", "showCancelAutoDispatchDialog", "cancelAutoDispatchAndExit", "loadUrlOrSearch", TvContractCompat.PARAM_INPUT, "updateNavButtons", "updateDesktopButtonState", "toggleDesktopMode", "handleBookmarkToggle", "updateBookmarkIcon", "showBookmarksDialog", "showHistoryDialog", "renderShortcutChips", "showShortcutActionDialog", "item", "Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;", "showAddOrEditShortcutDialog", "existingItem", "updateAdBlockIcon", "showAdBlockDialog", "showVideoPickerDialog", "pageTitle", "toggleIncognitoMode", "handleRemoteKeyEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "setupDraggablePlayButton", "addSniffedMedia", "source", "durationSec", "resolution", "detectedFormat", "targetTab", "addSniffedSubtitleRaw", "rawLabel", "rawLang", "addSniffedSubtitle", Constants.ScionAnalytics.PARAM_LABEL, "lang", "isValidPlayerIframeCandidate", "iframeUrl", "pageUrl", "scoreBrowserIframeCandidate", "extractYouTubeVideoId", "openYouTubePlayer", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "queue", "Lcom/gunes/tv/YouTubeQueueItem;", "updatePlayButtonState", "scoreMediaCandidate", "media", "selectBestMedia", "candidates", "isConfidentMedia", "triggerOnPageVideoScan", "mergeIframeResolveHeaders", "", "baseHeaders", "detectedHeaders", "parentUrl", "isUsableNativeCandidate", "candidate", "Lcom/gunes/tv/ResolvedStreamCandidate;", "tryResolveNativeForCurrentTab", "currentUrl", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "tryResolveDetectedIframeAsync", "isPassiveUnverifiedGuess", "isPlayerTriggerInProgress", "handlePlayInPlayerClick", "handleDownloadVideoClick", "triggerResolvedDownload", "launchIframeDownload", "observeBrowserDownloads", "playCompletedDownloadFromBrowser", "fileUri", "Landroid/net/Uri;", "cancelExtraction", "pauseAllWebMediaKeepTabsActive", "stopAndPauseAllWebPlayback", "isHlsUrl", "launchResolvedPlayer", "handleMHubPlayInterception", "playUrl", "showMHubAddDialog", "manifest", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "buildMHubErrorPageHtml", "siteUrl", "launchNativePlayer", "videoUrl", "launchIframePlayer", "buildBrowserPlayerHeaders", "onResume", "onPause", "onHiddenChanged", "hidden", "onDestroyView", "hideKeyboard", "isAdOrPreviewMediaUrl", "lowerUrl", "isAdMediaUrl", "setupWindowInsetsAndNotch", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "updateTopBarLayoutForOrientation", "isLandscape", "updateTabCounterBadge", "showTabSwitcherDialog", "POPUP_AD_PATTERNS", "isAdOrSpamUrl", "Companion", "TapTargetCoords", "BrowserTab", "SniffedMedia", "DetectedVideosAdapter", "BrowserBookmarksAdapter", "BrowserHistoryAdapter", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class WebBrowserFragment extends Fragment {
    public static final String ARG_AUTO_DISPATCH = "auto_dispatch_mode";
    public static final String ARG_BROWSER_ORIGIN = "browser_origin";
    public static final String ARG_BYPASS_NATIVE_RESOLVERS = "bypass_native_resolvers";
    public static final String ARG_INITIAL_REFERER = "initial_referer";
    public static final String ARG_SILENT_EPISODE = "silent_episode";
    public static final String ARG_SILENT_EXTRACTION = "silent_extraction";
    public static final String ARG_SILENT_IMDB_ID = "silent_imdb_id";
    public static final String ARG_SILENT_POSTER = "silent_poster";
    public static final String ARG_SILENT_SEASON = "silent_season";
    public static final String ARG_SILENT_SOURCE_ID = "silent_source_id";
    public static final String ARG_SILENT_START_POS = "silent_start_pos";
    public static final String ARG_SILENT_STREAM_ID = "silent_stream_id";
    public static final String ARG_SILENT_TITLE = "silent_title";
    public static final String ARG_SILENT_TMDB_ID = "silent_tmdb_id";
    public static final String ARG_VOD_EPISODE = "vod_episode";
    public static final String ARG_VOD_IMDB_ID = "vod_imdb_id";
    public static final String ARG_VOD_POSTER = "vod_poster";
    public static final String ARG_VOD_SEASON = "vod_season";
    public static final String ARG_VOD_SOURCE_ID = "vod_source_id";
    public static final String ARG_VOD_START_POS = "vod_start_pos";
    public static final String ARG_VOD_STREAM_ID = "vod_stream_id";
    public static final String ARG_VOD_TITLE = "vod_title";
    public static final String ARG_VOD_TMDB_ID = "vod_tmdb_id";
    public static final String DEFAULT_HOME_URL = "resource://android/assets/browser_home.html";
    private static final String LEGACY_ASSET_HOME_URL = "file:///android_asset/browser_home.html";
    private static String lastVisitedUrl;
    private IframeVideoExtractor activeExtractor;
    private int activeTabIndex;
    private BrowserAdBlockManager adBlockManager;
    private Integer autoDispatchEpisode;
    private String autoDispatchImdbId;
    private Job autoDispatchJob;
    private String autoDispatchMovieTitle;
    private String autoDispatchPosterUrl;
    private Integer autoDispatchSeason;
    private long autoDispatchStartPositionMs;
    private String autoDispatchTmdbId;
    private String autoDispatchVodStreamId;
    private BrowserBookmarkManager bookmarkManager;
    private OnBackPressedCallback browserBackCallback;
    private ImageButton btnAdBlock;
    private ImageButton btnAddBrowserTab;
    private Button btnAddShortcutChip;
    private ImageButton btnBack;
    private ImageButton btnBookmark;
    private ImageButton btnBookmarksList;
    private TextView btnBrowserDownloadAction;
    private ImageButton btnBrowserDownloadCancel;
    private ImageButton btnBrowserFullscreen;
    private View btnBrowserMouse;
    private TextView btnBrowserZoom;
    private Button btnCancelExtract;
    private ImageButton btnClearUrl;
    private ImageButton btnDesktopToggle;
    private ImageView btnDownloadInFab;
    private ImageButton btnExitFullscreen;
    private ImageButton btnForward;
    private ImageButton btnGo;
    private ImageButton btnHistory;
    private ImageButton btnHome;
    private ImageButton btnIncognito;
    private View btnPlayInPlayer;
    private View btnQuickActions;
    private ImageButton btnRefresh;
    private boolean bypassNativeResolvers;
    private AlertDialog cancelAutoDispatchDialog;
    private float cursorX;
    private float cursorY;
    private View dividerFabDownload;
    private Runnable downloadStripAutoHideRunnable;
    private EditText etUrl;
    private BrowserHistoryManager historyManager;
    private boolean isAutoDispatchMode;
    private boolean isDownPressed;
    private boolean isFullScreenWebMode;
    private boolean isIncognitoMode;
    private boolean isLeftPressed;
    private boolean isLongOkTriggered;
    private boolean isMouseModeActive;
    private boolean isOkPressed;
    private volatile boolean isPlayerTriggerInProgress;
    private boolean isRightPressed;
    private boolean isUpPressed;
    private boolean isUrlEditModeActive;
    private ImageView ivBrowserDownloadIcon;
    private ImageView ivMouseCursor;
    private ImageView ivPlayIcon;
    private long lastBrowserBackPressTime;
    private long lastDownTime;
    private String lastInterceptedYouTubeId;
    private long lastInterceptedYouTubeTs;
    private View layoutActionButtons;
    private View layoutBrowserDownloadInfo;
    private View layoutBrowserDownloadStrip;
    private LinearLayout layoutBrowserTabs;
    private View layoutBtnBrowserTabs;
    private FrameLayout layoutExtractingOverlay;
    private View layoutMouseHud;
    private FrameLayout layoutMouseOverlay;
    private View layoutNavButtons;
    private View layoutPlayInFab;
    private LinearLayout layoutPortraitButtonsHost;
    private LinearLayout layoutShortcutChips;
    private View layoutTabBarRow;
    private View layoutTopBarPortraitRow;
    private View layoutTopBarSingleRow;
    private View layoutUrlBarContainer;
    private FrameLayout layoutWebViewContainer;
    private long okDownTimestamp;
    private Function0<Unit> onAutoDispatchCanceled;
    private Function4<? super String, ? super Map<String, String>, ? super List<IframeVideoExtractor.ExtractedSubtitle>, ? super MediaSourceType, Unit> onAutoDispatchStreamResolved;
    private Function1<? super IframeVideoExtractor.ExtractedSubtitle, Unit> onAutoDispatchSubtitleFound;
    private ProgressBar pbBrowserDownload;
    private long pressStartTime;
    private ProgressBar progressBar;
    private HorizontalScrollView scrollBrowserTabs;
    private BrowserShortcutsManager shortcutsManager;
    private FrameLayout slotUrlBarLandscape;
    private FrameLayout slotUrlBarPortrait;
    private View topBarLayout;
    private TextView tvBrowserDownloadStats;
    private TextView tvBrowserDownloadTitle;
    private TextView tvBrowserTabCount;
    private TextView tvDetectedBadge;
    private TextView tvExtractingSubtitle;
    private TextView tvExtractingTitle;
    private TextView tvIncognitoBadge;
    private TextView tvPlayButtonText;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final CopyOnWriteArrayList<SniffedMedia> savedSniffedVideos = new CopyOnWriteArrayList<>();
    private static final CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> savedSniffedSubtitles = new CopyOnWriteArrayList<>();
    private static final ConcurrentHashMap.KeySetView<String, Boolean> promptedMHubDomains = ConcurrentHashMap.newKeySet();
    private static final ConcurrentHashMap<String, Pair<String, String>> gateTokenByHost = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap.KeySetView<String, Boolean> resolvingIframes = ConcurrentHashMap.newKeySet();
    private final String TAG = "WebBrowserFragment";
    private final Set<String> dismissedDownloadBannerKeys = new LinkedHashSet();
    private final List<BrowserTab> tabs = new ArrayList();
    private final CopyOnWriteArrayList<SniffedMedia> fallbackSniffedVideos = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> fallbackSniffedSubtitles = new CopyOnWriteArrayList<>();
    private volatile String currentPageUrl = "";
    private final AtomicBoolean autoDispatchExtractorAcquired = new AtomicBoolean(false);
    private String browserOrigin = "origin_web";
    private int autoDispatchVodSourceId = -1;
    private final AtomicBoolean isAutoplayDispatched = new AtomicBoolean(false);
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final float MIN_MOUSE_SPEED = 1.6f;
    private final float MAX_MOUSE_SPEED = 24.0f;
    private float mouseSpeed = 1.6f;
    private final Handler mouseTickerHandler = new Handler(Looper.getMainLooper());
    private final WebBrowserFragment$mouseTickerRunnable$1 mouseTickerRunnable = new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$mouseTickerRunnable$1
        @Override // java.lang.Runnable
        public void run() {
            float f;
            if (this.this$0.getIsMouseModeActive()) {
                if (this.this$0.isUpPressed || this.this$0.isDownPressed || this.this$0.isLeftPressed || this.this$0.isRightPressed) {
                    if (this.this$0.pressStartTime == 0) {
                        this.this$0.pressStartTime = SystemClock.uptimeMillis();
                    }
                    long jUptimeMillis = SystemClock.uptimeMillis() - this.this$0.pressStartTime;
                    WebBrowserFragment webBrowserFragment = this.this$0;
                    if (jUptimeMillis < 140) {
                        f = webBrowserFragment.MIN_MOUSE_SPEED;
                    } else if (jUptimeMillis < 420) {
                        f = (((jUptimeMillis - 140) / 280.0f) * (8.0f - this.this$0.MIN_MOUSE_SPEED)) + webBrowserFragment.MIN_MOUSE_SPEED;
                    } else {
                        f = jUptimeMillis < 900 ? (((jUptimeMillis - 420) / 480.0f) * (webBrowserFragment.MAX_MOUSE_SPEED - 8.0f)) + 8.0f : webBrowserFragment.MAX_MOUSE_SPEED;
                    }
                    webBrowserFragment.mouseSpeed = f;
                    float f2 = this.this$0.isUpPressed ? 0.0f - this.this$0.mouseSpeed : 0.0f;
                    if (this.this$0.isDownPressed) {
                        f2 += this.this$0.mouseSpeed;
                    }
                    float f3 = this.this$0.isLeftPressed ? 0.0f - this.this$0.mouseSpeed : 0.0f;
                    if (this.this$0.isRightPressed) {
                        f3 += this.this$0.mouseSpeed;
                    }
                    if (f3 != 0.0f && f2 != 0.0f) {
                        f3 *= 0.7071f;
                        f2 *= 0.7071f;
                    }
                    this.this$0.updateCursorPosition(f3, f2);
                    this.this$0.mouseTickerHandler.postDelayed(this, 16L);
                    return;
                }
                this.this$0.pressStartTime = 0L;
                WebBrowserFragment webBrowserFragment2 = this.this$0;
                webBrowserFragment2.mouseSpeed = webBrowserFragment2.MIN_MOUSE_SPEED;
            }
        }
    };
    private final Runnable hideHudRunnable = new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda35
        @Override // java.lang.Runnable
        public final void run() {
            WebBrowserFragment.hideHudRunnable$lambda$0(this.f$0);
        }
    };
    private final long LONG_PRESS_THRESHOLD_MS = 600;
    private final Handler longOkHandler = new Handler(Looper.getMainLooper());
    private final Runnable longOkRunnable = new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda36
        @Override // java.lang.Runnable
        public final void run() {
            WebBrowserFragment.longOkRunnable$lambda$0(this.f$0);
        }
    };

    /* JADX INFO: renamed from: mobileUserAgent$delegate, reason: from kotlin metadata */
    private final Lazy mobileUserAgent = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda37
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return WebBrowserFragment.mobileUserAgent_delegate$lambda$0(this.f$0);
        }
    });
    private final Function1<JSONObject, Unit> extensionListener = new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda38
        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Object obj) {
            return WebBrowserFragment.extensionListener$lambda$0(this.f$0, (JSONObject) obj);
        }
    };
    private final List<String> POPUP_AD_PATTERNS = CollectionsKt.listOf((Object[]) new String[]{"popads", "popcash", "adsterra", "exoclick", "juicyads", "trafficjunky", "acscdn", "histats", "cdnhipter", "grandvv", "statbest", "perfectadd", "provokepulse", "kralbet", "marsbet", "luxbet", "betin", "bahis", "casino", "slot", "bonus", "1xbet", "paribahis", "sahabet", "matbet", "jojobet", "onwin", "tipobet", "bets10", "mobilbahis", "casinomaxi", "mroyun", "onclick", "syndication", "directrev", "adkeeper", "propellerads", "monetag", "hilltopads", "richpush", "clickadu", "trafficstars", "adsco", "yandex.ru/clck", "doubleclick", "googlesyndication", "googleadservices", "pagead", "redirect", "go.php", "out.php", "banner", "cpmstar"});

    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[BrowserAdBlockManager.AdBlockLevel.values().length];
            try {
                iArr[BrowserAdBlockManager.AdBlockLevel.STANDARD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[BrowserAdBlockManager.AdBlockLevel.LIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[BrowserAdBlockManager.AdBlockLevel.OFF.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static final /* synthetic */ void access$updateNavButtons(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.updateNavButtons();
    }

    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\\\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b \n\u0002\u0010\t\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u000e\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0015\u001a\u00020\u00102\b\u0010\u0016\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u0017\u001a\u00020\u00052\b\u0010\u0016\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u0018\u001a\u00020\u00102\b\u0010\u0019\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u001a\u001a\u00020\u00102\b\u0010\u0016\u001a\u0004\u0018\u00010\u0005J\u001d\u0010\u001b\u001a\u00020\u00102\u0006\u0010\u001c\u001a\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u0010H\u0000¢\u0006\u0002\b\u001eJ\u0089\u0001\u0010 \u001a\u00020!2\b\b\u0002\u0010\"\u001a\u00020\u00102\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010$\u001a\u00020\u00052\b\b\u0002\u0010%\u001a\u00020&2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010(\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010+\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010,\u001a\u0004\u0018\u00010&2\n\b\u0002\u0010-\u001a\u0004\u0018\u00010&¢\u0006\u0002\u0010.J\u0097\u0001\u0010E\u001a\u00020!2\u0006\u0010#\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u00052\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010F\u001a\u00020G2\b\b\u0002\u0010%\u001a\u00020&2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010+\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010,\u001a\u0004\u0018\u00010&2\n\b\u0002\u0010-\u001a\u0004\u0018\u00010&2\b\b\u0002\u0010$\u001a\u00020\u00052\b\b\u0002\u0010H\u001a\u00020\u00102\n\b\u0002\u0010I\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010JJ\u0083\u0001\u0010K\u001a\u00020!2\u0006\u0010#\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u00052\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010F\u001a\u00020G2\b\b\u0002\u0010%\u001a\u00020&2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010+\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010,\u001a\u0004\u0018\u00010&2\n\b\u0002\u0010-\u001a\u0004\u0018\u00010&2\n\b\u0002\u0010I\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010LJ\u0006\u0010M\u001a\u00020NJ\u0017\u0010O\u001a\u00020\u00052\b\u0010P\u001a\u0004\u0018\u00010\u0005H\u0000¢\u0006\u0002\bQJ\u0017\u0010R\u001a\u00020\u00052\b\u0010P\u001a\u0004\u0018\u00010\u0005H\u0000¢\u0006\u0002\bSJC\u0010T\u001a\u00020\u00102\u0006\u0010U\u001a\u00020\u00052\b\u0010V\u001a\u0004\u0018\u00010\u00052\b\u0010W\u001a\u0004\u0018\u00010\u00052\b\u0010X\u001a\u0004\u0018\u00010\u00052\u0006\u0010Y\u001a\u00020\u00052\u0006\u0010Z\u001a\u00020\u0005H\u0000¢\u0006\u0002\b[R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\tX\u0082\u0004¢\u0006\u0002\n\u0000RN\u0010\r\u001aB\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00100\u0010 \u000f* \u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00100\u0010\u0018\u00010\u000e0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u0011\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00130\u0012X\u0082\u0004¢\u0006\u0002\n\u0000RN\u0010\u0014\u001aB\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00100\u0010 \u000f* \u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u00100\u0010\u0018\u00010\u000e0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\\"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$Companion;", "", "<init>", "()V", "DEFAULT_HOME_URL", "", "LEGACY_ASSET_HOME_URL", "lastVisitedUrl", "savedSniffedVideos", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;", "savedSniffedSubtitles", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "promptedMHubDomains", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "kotlin.jvm.PlatformType", "", "gateTokenByHost", "Ljava/util/concurrent/ConcurrentHashMap;", "Lkotlin/Pair;", "resolvingIframes", "isHomePage", ImagesContract.URL, "normalizeHomeUrlIfNeeded", "isGoogleDomain", "hostOrUrl", "isGoogleSearchUrl", "shouldAllowAutoplayPermission", "isAutoDispatchMode", "isPlayerTriggerInProgress", "shouldAllowAutoplayPermission$app_release", "ARG_BROWSER_ORIGIN", "newInstance", "Lcom/gunes/tv/WebBrowserFragment;", "forceReload", "targetUrl", "origin", "sourceId", "", "streamId", TvContractCompat.ProgramColumns.COLUMN_TITLE, "posterUrl", "tmdbId", "imdbId", "season", "episode", "(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/gunes/tv/WebBrowserFragment;", "ARG_AUTO_DISPATCH", "ARG_SILENT_EXTRACTION", "ARG_VOD_TITLE", "ARG_SILENT_TITLE", "ARG_VOD_POSTER", "ARG_SILENT_POSTER", "ARG_VOD_START_POS", "ARG_SILENT_START_POS", "ARG_VOD_SOURCE_ID", "ARG_SILENT_SOURCE_ID", "ARG_VOD_STREAM_ID", "ARG_SILENT_STREAM_ID", "ARG_VOD_TMDB_ID", "ARG_SILENT_TMDB_ID", "ARG_VOD_IMDB_ID", "ARG_SILENT_IMDB_ID", "ARG_VOD_SEASON", "ARG_SILENT_SEASON", "ARG_VOD_EPISODE", "ARG_SILENT_EPISODE", "ARG_BYPASS_NATIVE_RESOLVERS", "ARG_INITIAL_REFERER", "newInstanceForAutoDispatch", "startPositionMs", "", "bypassNativeResolvers", "refererUrl", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;ZLjava/lang/String;)Lcom/gunes/tv/WebBrowserFragment;", "newInstanceForSilentExtraction", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Lcom/gunes/tv/WebBrowserFragment;", "clearSavedState", "", "normalizePageComparisonUrl", "rawUrl", "normalizePageComparisonUrl$app_release", "normalizeUrlPathKey", "normalizeUrlPathKey$app_release", "isStaleBrowserEvent", "tabUrl", "currentIframeUrl", "stalePageUrl", "staleIframeUrl", "eventPageUrl", "eventOriginOrIframeUrl", "isStaleBrowserEvent$app_release", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final boolean shouldAllowAutoplayPermission$app_release(boolean isAutoDispatchMode, boolean isPlayerTriggerInProgress) {
            return isAutoDispatchMode || isPlayerTriggerInProgress;
        }

        private Companion() {
        }

        public final boolean isHomePage(String url) {
            if (url == null) {
                url = "";
            }
            String string = StringsKt.trim((CharSequence) url).toString();
            return Intrinsics.areEqual(string, WebBrowserFragment.DEFAULT_HOME_URL) || Intrinsics.areEqual(string, WebBrowserFragment.LEGACY_ASSET_HOME_URL) || StringsKt.startsWith$default(string, "resource://android/assets/browser_home", false, 2, (Object) null) || StringsKt.startsWith$default(string, "file:///android_asset/browser_home", false, 2, (Object) null) || Intrinsics.areEqual(string, "about:blank") || Intrinsics.areEqual(string, "gunestv://home") || Intrinsics.areEqual(string, "about:home");
        }

        public final String normalizeHomeUrlIfNeeded(String url) {
            if (url == null) {
                url = "";
            }
            String string = StringsKt.trim((CharSequence) url).toString();
            return (Intrinsics.areEqual(string, WebBrowserFragment.LEGACY_ASSET_HOME_URL) || StringsKt.startsWith$default(string, "file:///android_asset/browser_home", false, 2, (Object) null)) ? WebBrowserFragment.DEFAULT_HOME_URL : string;
        }

        public final boolean isGoogleDomain(String hostOrUrl) {
            String lowerCase;
            if (hostOrUrl != null) {
                lowerCase = hostOrUrl.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (lowerCase == null) {
                lowerCase = "";
            }
            String str = lowerCase;
            return StringsKt.contains$default((CharSequence) str, (CharSequence) Constants.MessagePayloadKeys.RESERVED_PREFIX, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "gstatic.com", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".google", false, 2, (Object) null);
        }

        public final boolean isGoogleSearchUrl(String url) {
            return isGoogleDomain(url);
        }

        public static /* synthetic */ WebBrowserFragment newInstance$default(Companion companion, boolean z, String str, String str2, int i, String str3, String str4, String str5, String str6, String str7, Integer num, Integer num2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                z = false;
            }
            if ((i2 & 2) != 0) {
                str = null;
            }
            if ((i2 & 4) != 0) {
                str2 = "origin_web";
            }
            if ((i2 & 8) != 0) {
                i = -1;
            }
            if ((i2 & 16) != 0) {
                str3 = null;
            }
            if ((i2 & 32) != 0) {
                str4 = null;
            }
            if ((i2 & 64) != 0) {
                str5 = null;
            }
            if ((i2 & 128) != 0) {
                str6 = null;
            }
            if ((i2 & 256) != 0) {
                str7 = null;
            }
            if ((i2 & 512) != 0) {
                num = null;
            }
            return companion.newInstance(z, str, str2, i, str3, str4, str5, str6, str7, num, (i2 & 1024) != 0 ? null : num2);
        }

        public final WebBrowserFragment newInstance(boolean forceReload, String targetUrl, String origin, int sourceId, String streamId, String title, String posterUrl, String tmdbId, String imdbId, Integer season, Integer episode) {
            Intrinsics.checkNotNullParameter(origin, "origin");
            if (forceReload) {
                clearSavedState();
            }
            WebBrowserFragment webBrowserFragment = new WebBrowserFragment();
            Bundle bundle = new Bundle();
            bundle.putBoolean("force_reload", forceReload);
            if (targetUrl != null) {
                bundle.putString("target_url", targetUrl);
            }
            bundle.putString(WebBrowserFragment.ARG_BROWSER_ORIGIN, origin);
            if (sourceId != -1) {
                bundle.putInt(WebBrowserFragment.ARG_VOD_SOURCE_ID, sourceId);
            }
            if (streamId != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_STREAM_ID, streamId);
            }
            if (title != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_TITLE, title);
            }
            if (posterUrl != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_POSTER, posterUrl);
            }
            if (tmdbId != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_TMDB_ID, tmdbId);
            }
            if (imdbId != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_IMDB_ID, imdbId);
            }
            if (season != null) {
                bundle.putInt(WebBrowserFragment.ARG_VOD_SEASON, season.intValue());
            }
            if (episode != null) {
                bundle.putInt(WebBrowserFragment.ARG_VOD_EPISODE, episode.intValue());
            }
            webBrowserFragment.setArguments(bundle);
            return webBrowserFragment;
        }

        public static /* synthetic */ WebBrowserFragment newInstanceForAutoDispatch$default(Companion companion, String str, String str2, String str3, long j, int i, String str4, String str5, String str6, Integer num, Integer num2, String str7, boolean z, String str8, int i2, Object obj) {
            return companion.newInstanceForAutoDispatch(str, str2, (i2 & 4) != 0 ? null : str3, (i2 & 8) != 0 ? 0L : j, (i2 & 16) != 0 ? -1 : i, (i2 & 32) != 0 ? null : str4, (i2 & 64) != 0 ? null : str5, (i2 & 128) != 0 ? null : str6, (i2 & 256) != 0 ? null : num, (i2 & 512) != 0 ? null : num2, (i2 & 1024) != 0 ? "origin_vod" : str7, (i2 & 2048) != 0 ? false : z, (i2 & 4096) != 0 ? null : str8);
        }

        public final WebBrowserFragment newInstanceForAutoDispatch(String targetUrl, String title, String posterUrl, long startPositionMs, int sourceId, String streamId, String tmdbId, String imdbId, Integer season, Integer episode, String origin, boolean bypassNativeResolvers, String refererUrl) {
            Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(origin, "origin");
            WebBrowserFragment webBrowserFragment = new WebBrowserFragment();
            Bundle bundle = new Bundle();
            bundle.putBoolean("force_reload", true);
            bundle.putString("target_url", targetUrl);
            bundle.putBoolean(WebBrowserFragment.ARG_AUTO_DISPATCH, true);
            bundle.putBoolean(WebBrowserFragment.ARG_SILENT_EXTRACTION, true);
            bundle.putBoolean(WebBrowserFragment.ARG_BYPASS_NATIVE_RESOLVERS, bypassNativeResolvers);
            if (refererUrl != null) {
                String str = !StringsKt.isBlank(refererUrl) ? refererUrl : null;
                if (str != null) {
                    bundle.putString(WebBrowserFragment.ARG_INITIAL_REFERER, str);
                }
            }
            bundle.putString(WebBrowserFragment.ARG_BROWSER_ORIGIN, origin);
            bundle.putString(WebBrowserFragment.ARG_VOD_TITLE, title);
            if (posterUrl != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_POSTER, posterUrl);
            }
            bundle.putLong(WebBrowserFragment.ARG_VOD_START_POS, startPositionMs);
            bundle.putInt(WebBrowserFragment.ARG_VOD_SOURCE_ID, sourceId);
            if (streamId != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_STREAM_ID, streamId);
            }
            if (tmdbId != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_TMDB_ID, tmdbId);
            }
            if (imdbId != null) {
                bundle.putString(WebBrowserFragment.ARG_VOD_IMDB_ID, imdbId);
            }
            if (season != null) {
                bundle.putInt(WebBrowserFragment.ARG_VOD_SEASON, season.intValue());
            }
            if (episode != null) {
                bundle.putInt(WebBrowserFragment.ARG_VOD_EPISODE, episode.intValue());
            }
            webBrowserFragment.setArguments(bundle);
            return webBrowserFragment;
        }

        public static /* synthetic */ WebBrowserFragment newInstanceForSilentExtraction$default(Companion companion, String str, String str2, String str3, long j, int i, String str4, String str5, String str6, Integer num, Integer num2, String str7, int i2, Object obj) {
            if ((i2 & 4) != 0) {
                str3 = null;
            }
            if ((i2 & 8) != 0) {
                j = 0;
            }
            if ((i2 & 16) != 0) {
                i = -1;
            }
            if ((i2 & 32) != 0) {
                str4 = null;
            }
            if ((i2 & 64) != 0) {
                str5 = null;
            }
            if ((i2 & 128) != 0) {
                str6 = null;
            }
            if ((i2 & 256) != 0) {
                num = null;
            }
            if ((i2 & 512) != 0) {
                num2 = null;
            }
            if ((i2 & 1024) != 0) {
                str7 = null;
            }
            return companion.newInstanceForSilentExtraction(str, str2, str3, j, i, str4, str5, str6, num, num2, str7);
        }

        public final WebBrowserFragment newInstanceForSilentExtraction(String targetUrl, String title, String posterUrl, long startPositionMs, int sourceId, String streamId, String tmdbId, String imdbId, Integer season, Integer episode, String refererUrl) {
            Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
            Intrinsics.checkNotNullParameter(title, "title");
            return newInstanceForAutoDispatch$default(this, targetUrl, title, posterUrl, startPositionMs, sourceId, streamId, tmdbId, imdbId, season, episode, null, false, refererUrl, 3072, null);
        }

        public final void clearSavedState() {
            WebBrowserFragment.lastVisitedUrl = null;
            WebBrowserFragment.savedSniffedVideos.clear();
            WebBrowserFragment.savedSniffedSubtitles.clear();
        }

        public final String normalizePageComparisonUrl$app_release(String rawUrl) {
            String string = rawUrl != null ? StringsKt.trim((CharSequence) rawUrl).toString() : null;
            if (string == null) {
                string = "";
            }
            if (StringsKt.isBlank(string)) {
                return "";
            }
            String lowerCase = StringsKt.trimEnd(new Regex("[?&]__cf_chl_[a-zA-Z0-9_]+=[^&]*").replace(StringsKt.substringBefore$default(string, '#', (String) null, 2, (Object) null), ""), '?', Typography.amp, '/').toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            return lowerCase;
        }

        public final String normalizeUrlPathKey$app_release(String rawUrl) {
            String strNormalizePageComparisonUrl$app_release = normalizePageComparisonUrl$app_release(rawUrl);
            if (StringsKt.isBlank(strNormalizePageComparisonUrl$app_release)) {
                return "";
            }
            String strTrimEnd = StringsKt.trimEnd(StringsKt.substringBefore$default(strNormalizePageComparisonUrl$app_release, '?', (String) null, 2, (Object) null), '/');
            return StringsKt.endsWith$default(strTrimEnd, ".php", false, 2, (Object) null) ? strNormalizePageComparisonUrl$app_release : strTrimEnd;
        }

        public final boolean isStaleBrowserEvent$app_release(String tabUrl, String currentIframeUrl, String stalePageUrl, String staleIframeUrl, String eventPageUrl, String eventOriginOrIframeUrl) {
            Intrinsics.checkNotNullParameter(tabUrl, "tabUrl");
            Intrinsics.checkNotNullParameter(eventPageUrl, "eventPageUrl");
            Intrinsics.checkNotNullParameter(eventOriginOrIframeUrl, "eventOriginOrIframeUrl");
            String strNormalizeUrlPathKey$app_release = normalizeUrlPathKey$app_release(tabUrl);
            if (!StringsKt.isBlank(strNormalizeUrlPathKey$app_release) && !Intrinsics.areEqual(tabUrl, "about:blank")) {
                String strNormalizeUrlPathKey$app_release2 = normalizeUrlPathKey$app_release(currentIframeUrl);
                String strNormalizeUrlPathKey$app_release3 = normalizeUrlPathKey$app_release(eventPageUrl);
                String strNormalizeUrlPathKey$app_release4 = normalizeUrlPathKey$app_release(eventOriginOrIframeUrl);
                if (!StringsKt.isBlank(strNormalizeUrlPathKey$app_release3) && Intrinsics.areEqual(strNormalizeUrlPathKey$app_release3, strNormalizeUrlPathKey$app_release)) {
                    return false;
                }
                if (!StringsKt.isBlank(strNormalizeUrlPathKey$app_release4) && Intrinsics.areEqual(strNormalizeUrlPathKey$app_release4, strNormalizeUrlPathKey$app_release)) {
                    return false;
                }
                if (!StringsKt.isBlank(strNormalizeUrlPathKey$app_release2) && (Intrinsics.areEqual(strNormalizeUrlPathKey$app_release3, strNormalizeUrlPathKey$app_release2) || Intrinsics.areEqual(strNormalizeUrlPathKey$app_release4, strNormalizeUrlPathKey$app_release2))) {
                    return false;
                }
                String strNormalizeUrlPathKey$app_release5 = normalizeUrlPathKey$app_release(staleIframeUrl);
                if (!StringsKt.isBlank(strNormalizeUrlPathKey$app_release5) && !Intrinsics.areEqual(strNormalizeUrlPathKey$app_release5, strNormalizeUrlPathKey$app_release2) && (Intrinsics.areEqual(strNormalizeUrlPathKey$app_release4, strNormalizeUrlPathKey$app_release5) || Intrinsics.areEqual(strNormalizeUrlPathKey$app_release3, strNormalizeUrlPathKey$app_release5))) {
                    return true;
                }
                String strNormalizeUrlPathKey$app_release6 = normalizeUrlPathKey$app_release(stalePageUrl);
                if (!StringsKt.isBlank(strNormalizeUrlPathKey$app_release6) && !Intrinsics.areEqual(strNormalizeUrlPathKey$app_release6, strNormalizeUrlPathKey$app_release) && (Intrinsics.areEqual(strNormalizeUrlPathKey$app_release3, strNormalizeUrlPathKey$app_release6) || Intrinsics.areEqual(strNormalizeUrlPathKey$app_release4, strNormalizeUrlPathKey$app_release6))) {
                    return true;
                }
            }
            return false;
        }
    }

    public final Function4<String, Map<String, String>, List<IframeVideoExtractor.ExtractedSubtitle>, MediaSourceType, Unit> getOnAutoDispatchStreamResolved() {
        return this.onAutoDispatchStreamResolved;
    }

    public final void setOnAutoDispatchStreamResolved(Function4<? super String, ? super Map<String, String>, ? super List<IframeVideoExtractor.ExtractedSubtitle>, ? super MediaSourceType, Unit> function4) {
        this.onAutoDispatchStreamResolved = function4;
    }

    public final Function1<IframeVideoExtractor.ExtractedSubtitle, Unit> getOnAutoDispatchSubtitleFound() {
        return this.onAutoDispatchSubtitleFound;
    }

    public final void setOnAutoDispatchSubtitleFound(Function1<? super IframeVideoExtractor.ExtractedSubtitle, Unit> function1) {
        this.onAutoDispatchSubtitleFound = function1;
    }

    public final Function0<Unit> getOnAutoDispatchCanceled() {
        return this.onAutoDispatchCanceled;
    }

    public final void setOnAutoDispatchCanceled(Function0<Unit> function0) {
        this.onAutoDispatchCanceled = function0;
    }

    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J1\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;", "", "x", "", "y", "vw", "vh", "<init>", "(FFFF)V", "getX", "()F", "getY", "getVw", "getVh", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class TapTargetCoords {
        public static final int $stable = 0;
        private final float vh;
        private final float vw;
        private final float x;
        private final float y;

        public static /* synthetic */ TapTargetCoords copy$default(TapTargetCoords tapTargetCoords, float f, float f2, float f3, float f4, int i, Object obj) {
            if ((i & 1) != 0) {
                f = tapTargetCoords.x;
            }
            if ((i & 2) != 0) {
                f2 = tapTargetCoords.y;
            }
            if ((i & 4) != 0) {
                f3 = tapTargetCoords.vw;
            }
            if ((i & 8) != 0) {
                f4 = tapTargetCoords.vh;
            }
            return tapTargetCoords.copy(f, f2, f3, f4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final float getX() {
            return this.x;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final float getY() {
            return this.y;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final float getVw() {
            return this.vw;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final float getVh() {
            return this.vh;
        }

        public final TapTargetCoords copy(float x, float y, float vw, float vh) {
            return new TapTargetCoords(x, y, vw, vh);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof TapTargetCoords)) {
                return false;
            }
            TapTargetCoords tapTargetCoords = (TapTargetCoords) other;
            return Float.compare(this.x, tapTargetCoords.x) == 0 && Float.compare(this.y, tapTargetCoords.y) == 0 && Float.compare(this.vw, tapTargetCoords.vw) == 0 && Float.compare(this.vh, tapTargetCoords.vh) == 0;
        }

        public int hashCode() {
            return (((((Float.hashCode(this.x) * 31) + Float.hashCode(this.y)) * 31) + Float.hashCode(this.vw)) * 31) + Float.hashCode(this.vh);
        }

        public String toString() {
            return "TapTargetCoords(x=" + this.x + ", y=" + this.y + ", vw=" + this.vw + ", vh=" + this.vh + ")";
        }

        public TapTargetCoords(float f, float f2, float f3, float f4) {
            this.x = f;
            this.y = f2;
            this.vw = f3;
            this.vh = f4;
        }

        public final float getX() {
            return this.x;
        }

        public final float getY() {
            return this.y;
        }

        public final float getVw() {
            return this.vw;
        }

        public final float getVh() {
            return this.vh;
        }
    }

    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000l\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010#\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\bj\b\u0087\b\u0018\u00002\u00020\u0001BÑ\u0002\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\t\u001a\u00020\u0003\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b\u0012\b\b\u0002\u0010\f\u001a\u00020\u000b\u0012\b\b\u0002\u0010\r\u001a\u00020\u000e\u0012\u000e\b\u0002\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u0010\u0012\u000e\b\u0002\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u0010\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003\u0012\u0014\b\u0002\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0016\u0012\u000e\b\u0002\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00030\u0018\u0012\b\b\u0002\u0010\u0019\u001a\u00020\u000b\u0012\b\b\u0002\u0010\u001a\u001a\u00020\u000b\u0012\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d\u0012\b\b\u0002\u0010\u001e\u001a\u00020\u000e\u0012\b\b\u0002\u0010\u001f\u001a\u00020\u000b\u0012\b\b\u0002\u0010 \u001a\u00020\u000b\u0012\b\b\u0002\u0010!\u001a\u00020\u000b\u0012\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010#\u0012\b\b\u0002\u0010$\u001a\u00020\u000e\u0012\b\b\u0002\u0010%\u001a\u00020&\u0012\b\b\u0002\u0010'\u001a\u00020\u0003\u0012\n\b\u0002\u0010(\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010*\u001a\u00020\u000b\u0012\n\b\u0002\u0010+\u001a\u0004\u0018\u00010,¢\u0006\u0004\b-\u0010.J\t\u0010t\u001a\u00020\u0003HÆ\u0003J\t\u0010u\u001a\u00020\u0005HÆ\u0003J\t\u0010v\u001a\u00020\u0007HÆ\u0003J\t\u0010w\u001a\u00020\u0003HÆ\u0003J\t\u0010x\u001a\u00020\u0003HÆ\u0003J\t\u0010y\u001a\u00020\u000bHÆ\u0003J\t\u0010z\u001a\u00020\u000bHÆ\u0003J\t\u0010{\u001a\u00020\u000eHÆ\u0003J\u000f\u0010|\u001a\b\u0012\u0004\u0012\u00020\u00110\u0010HÆ\u0003J\u000f\u0010}\u001a\b\u0012\u0004\u0012\u00020\u00130\u0010HÆ\u0003J\u000b\u0010~\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\u007f\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0016HÆ\u0003J\u0010\u0010\u0080\u0001\u001a\b\u0012\u0004\u0012\u00020\u00030\u0018HÆ\u0003J\n\u0010\u0081\u0001\u001a\u00020\u000bHÆ\u0003J\n\u0010\u0082\u0001\u001a\u00020\u000bHÆ\u0003J\f\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\f\u0010\u0084\u0001\u001a\u0004\u0018\u00010\u001dHÆ\u0003J\n\u0010\u0085\u0001\u001a\u00020\u000eHÆ\u0003J\n\u0010\u0086\u0001\u001a\u00020\u000bHÆ\u0003J\n\u0010\u0087\u0001\u001a\u00020\u000bHÆ\u0003J\n\u0010\u0088\u0001\u001a\u00020\u000bHÆ\u0003J\f\u0010\u0089\u0001\u001a\u0004\u0018\u00010#HÆ\u0003J\n\u0010\u008a\u0001\u001a\u00020\u000eHÆ\u0003J\n\u0010\u008b\u0001\u001a\u00020&HÆ\u0003J\n\u0010\u008c\u0001\u001a\u00020\u0003HÆ\u0003J\f\u0010\u008d\u0001\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\f\u0010\u008e\u0001\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\n\u0010\u008f\u0001\u001a\u00020\u000bHÆ\u0003J\f\u0010\u0090\u0001\u001a\u0004\u0018\u00010,HÆ\u0003JØ\u0002\u0010\u0091\u0001\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\u000b2\b\b\u0002\u0010\r\u001a\u00020\u000e2\u000e\b\u0002\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u00102\u000e\b\u0002\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u00102\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00032\u0014\b\u0002\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00162\u000e\b\u0002\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00030\u00182\b\b\u0002\u0010\u0019\u001a\u00020\u000b2\b\b\u0002\u0010\u001a\u001a\u00020\u000b2\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u000e2\b\b\u0002\u0010\u001f\u001a\u00020\u000b2\b\b\u0002\u0010 \u001a\u00020\u000b2\b\b\u0002\u0010!\u001a\u00020\u000b2\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010#2\b\b\u0002\u0010$\u001a\u00020\u000e2\b\b\u0002\u0010%\u001a\u00020&2\b\b\u0002\u0010'\u001a\u00020\u00032\n\b\u0002\u0010(\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010*\u001a\u00020\u000b2\n\b\u0002\u0010+\u001a\u0004\u0018\u00010,HÆ\u0001J\u0015\u0010\u0092\u0001\u001a\u00020\u000b2\t\u0010\u0093\u0001\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\n\u0010\u0094\u0001\u001a\u00020\u000eHÖ\u0001J\n\u0010\u0095\u0001\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b/\u00100R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b1\u00102R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b3\u00104R\u001a\u0010\b\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b5\u00100\"\u0004\b6\u00107R\u001a\u0010\t\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b8\u00100\"\u0004\b9\u00107R\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b:\u0010;\"\u0004\b<\u0010=R\u001a\u0010\f\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b>\u0010;\"\u0004\b?\u0010=R\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b@\u0010A\"\u0004\bB\u0010CR\u0017\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u0010¢\u0006\b\n\u0000\u001a\u0004\bD\u0010ER\u0017\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u0010¢\u0006\b\n\u0000\u001a\u0004\bF\u0010ER\u001c\u0010\u0014\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bG\u00100\"\u0004\bH\u00107R&\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0016X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bI\u0010J\"\u0004\bK\u0010LR\u0017\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00030\u0018¢\u0006\b\n\u0000\u001a\u0004\bM\u0010NR\u001a\u0010\u0019\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010;\"\u0004\bO\u0010=R\u001a\u0010\u001a\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bP\u0010;\"\u0004\bQ\u0010=R\u001c\u0010\u001b\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bR\u00100\"\u0004\bS\u00107R\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bT\u0010U\"\u0004\bV\u0010WR\u001a\u0010\u001e\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bX\u0010A\"\u0004\bY\u0010CR\u001a\u0010\u001f\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001f\u0010;\"\u0004\bZ\u0010=R\u001a\u0010 \u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b[\u0010;\"\u0004\b\\\u0010=R\u001a\u0010!\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010;\"\u0004\b]\u0010=R\u001c\u0010\"\u001a\u0004\u0018\u00010#X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b^\u0010_\"\u0004\b`\u0010aR\u001a\u0010$\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bb\u0010A\"\u0004\bc\u0010CR\u001a\u0010%\u001a\u00020&X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bd\u0010e\"\u0004\bf\u0010gR\u001a\u0010'\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bh\u00100\"\u0004\bi\u00107R\u001c\u0010(\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bj\u00100\"\u0004\bk\u00107R\u001c\u0010)\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bl\u00100\"\u0004\bm\u00107R\u001a\u0010*\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bn\u0010;\"\u0004\bo\u0010=R\u001c\u0010+\u001a\u0004\u0018\u00010,X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bp\u0010q\"\u0004\br\u0010s¨\u0006\u0096\u0001"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$BrowserTab;", "", "id", "", "geckoView", "Lorg/mozilla/geckoview/GeckoView;", "session", "Lorg/mozilla/geckoview/GeckoSession;", ImagesContract.URL, TvContractCompat.ProgramColumns.COLUMN_TITLE, "canGoBack", "", "canGoForward", "scrollY", "", "sniffedVideos", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;", "sniffedSubtitles", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "detectedPlayerIframeUrl", "detectedPlayerIframeHeaders", "", "attemptedNativeIframes", "", "isDesktopMode", "manualDesktopOverrideForYouTube", "posterUrl", "activeMediaSession", "Lorg/mozilla/geckoview/MediaSession;", "nativeMediaDurationSec", "isPageLoading", "hasLoadError", "isPageNavReady", "lastTapTarget", "Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;", "autoTapCount", "pageSessionId", "", "lastCommittedLocationUrl", "stalePageUrlFromPreviousPage", "staleIframeUrlFromPreviousPage", "needsProcessRecovery", "savedSessionState", "Lorg/mozilla/geckoview/GeckoSession$SessionState;", "<init>", "(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)V", "getId", "()Ljava/lang/String;", "getGeckoView", "()Lorg/mozilla/geckoview/GeckoView;", "getSession", "()Lorg/mozilla/geckoview/GeckoSession;", "getUrl", "setUrl", "(Ljava/lang/String;)V", "getTitle", "setTitle", "getCanGoBack", "()Z", "setCanGoBack", "(Z)V", "getCanGoForward", "setCanGoForward", "getScrollY", "()I", "setScrollY", "(I)V", "getSniffedVideos", "()Ljava/util/concurrent/CopyOnWriteArrayList;", "getSniffedSubtitles", "getDetectedPlayerIframeUrl", "setDetectedPlayerIframeUrl", "getDetectedPlayerIframeHeaders", "()Ljava/util/Map;", "setDetectedPlayerIframeHeaders", "(Ljava/util/Map;)V", "getAttemptedNativeIframes", "()Ljava/util/Set;", "setDesktopMode", "getManualDesktopOverrideForYouTube", "setManualDesktopOverrideForYouTube", "getPosterUrl", "setPosterUrl", "getActiveMediaSession", "()Lorg/mozilla/geckoview/MediaSession;", "setActiveMediaSession", "(Lorg/mozilla/geckoview/MediaSession;)V", "getNativeMediaDurationSec", "setNativeMediaDurationSec", "setPageLoading", "getHasLoadError", "setHasLoadError", "setPageNavReady", "getLastTapTarget", "()Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;", "setLastTapTarget", "(Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;)V", "getAutoTapCount", "setAutoTapCount", "getPageSessionId", "()J", "setPageSessionId", "(J)V", "getLastCommittedLocationUrl", "setLastCommittedLocationUrl", "getStalePageUrlFromPreviousPage", "setStalePageUrlFromPreviousPage", "getStaleIframeUrlFromPreviousPage", "setStaleIframeUrlFromPreviousPage", "getNeedsProcessRecovery", "setNeedsProcessRecovery", "getSavedSessionState", "()Lorg/mozilla/geckoview/GeckoSession$SessionState;", "setSavedSessionState", "(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component20", "component21", "component22", "component23", "component24", "component25", "component26", "component27", "component28", "component29", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class BrowserTab {
        public static final int $stable = 8;
        private MediaSession activeMediaSession;
        private final Set<String> attemptedNativeIframes;
        private int autoTapCount;
        private boolean canGoBack;
        private boolean canGoForward;
        private volatile Map<String, String> detectedPlayerIframeHeaders;
        private String detectedPlayerIframeUrl;
        private final GeckoView geckoView;
        private volatile boolean hasLoadError;
        private final String id;
        private boolean isDesktopMode;
        private volatile boolean isPageLoading;
        private volatile boolean isPageNavReady;
        private volatile String lastCommittedLocationUrl;
        private TapTargetCoords lastTapTarget;
        private boolean manualDesktopOverrideForYouTube;
        private volatile int nativeMediaDurationSec;
        private volatile boolean needsProcessRecovery;
        private volatile long pageSessionId;
        private String posterUrl;
        private volatile GeckoSession.SessionState savedSessionState;
        private int scrollY;
        private final GeckoSession session;
        private final CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles;
        private final CopyOnWriteArrayList<SniffedMedia> sniffedVideos;
        private volatile String staleIframeUrlFromPreviousPage;
        private volatile String stalePageUrlFromPreviousPage;
        private String title;
        private String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ BrowserTab copy$default(BrowserTab browserTab, String str, GeckoView geckoView, GeckoSession geckoSession, String str2, String str3, boolean z, boolean z2, int i, CopyOnWriteArrayList copyOnWriteArrayList, CopyOnWriteArrayList copyOnWriteArrayList2, String str4, Map map, Set set, boolean z3, boolean z4, String str5, MediaSession mediaSession, int i2, boolean z5, boolean z6, boolean z7, TapTargetCoords tapTargetCoords, int i3, long j, String str6, String str7, String str8, boolean z8, GeckoSession.SessionState sessionState, int i4, Object obj) {
            GeckoSession.SessionState sessionState2;
            boolean z9;
            String str9 = (i4 & 1) != 0 ? browserTab.id : str;
            GeckoView geckoView2 = (i4 & 2) != 0 ? browserTab.geckoView : geckoView;
            GeckoSession geckoSession2 = (i4 & 4) != 0 ? browserTab.session : geckoSession;
            String str10 = (i4 & 8) != 0 ? browserTab.url : str2;
            String str11 = (i4 & 16) != 0 ? browserTab.title : str3;
            boolean z10 = (i4 & 32) != 0 ? browserTab.canGoBack : z;
            boolean z11 = (i4 & 64) != 0 ? browserTab.canGoForward : z2;
            int i5 = (i4 & 128) != 0 ? browserTab.scrollY : i;
            CopyOnWriteArrayList copyOnWriteArrayList3 = (i4 & 256) != 0 ? browserTab.sniffedVideos : copyOnWriteArrayList;
            CopyOnWriteArrayList copyOnWriteArrayList4 = (i4 & 512) != 0 ? browserTab.sniffedSubtitles : copyOnWriteArrayList2;
            String str12 = (i4 & 1024) != 0 ? browserTab.detectedPlayerIframeUrl : str4;
            Map map2 = (i4 & 2048) != 0 ? browserTab.detectedPlayerIframeHeaders : map;
            Set set2 = (i4 & 4096) != 0 ? browserTab.attemptedNativeIframes : set;
            boolean z12 = (i4 & 8192) != 0 ? browserTab.isDesktopMode : z3;
            String str13 = str9;
            boolean z13 = (i4 & 16384) != 0 ? browserTab.manualDesktopOverrideForYouTube : z4;
            String str14 = (i4 & 32768) != 0 ? browserTab.posterUrl : str5;
            MediaSession mediaSession2 = (i4 & 65536) != 0 ? browserTab.activeMediaSession : mediaSession;
            int i6 = (i4 & 131072) != 0 ? browserTab.nativeMediaDurationSec : i2;
            boolean z14 = (i4 & 262144) != 0 ? browserTab.isPageLoading : z5;
            boolean z15 = (i4 & 524288) != 0 ? browserTab.hasLoadError : z6;
            boolean z16 = (i4 & 1048576) != 0 ? browserTab.isPageNavReady : z7;
            TapTargetCoords tapTargetCoords2 = (i4 & 2097152) != 0 ? browserTab.lastTapTarget : tapTargetCoords;
            int i7 = (i4 & 4194304) != 0 ? browserTab.autoTapCount : i3;
            boolean z17 = z13;
            long j2 = (i4 & 8388608) != 0 ? browserTab.pageSessionId : j;
            String str15 = (i4 & 16777216) != 0 ? browserTab.lastCommittedLocationUrl : str6;
            String str16 = (i4 & GroupFlagsKt.HasAuxSlotFlag) != 0 ? browserTab.stalePageUrlFromPreviousPage : str7;
            String str17 = str15;
            String str18 = (i4 & 67108864) != 0 ? browserTab.staleIframeUrlFromPreviousPage : str8;
            boolean z18 = (i4 & 134217728) != 0 ? browserTab.needsProcessRecovery : z8;
            if ((i4 & 268435456) != 0) {
                z9 = z18;
                sessionState2 = browserTab.savedSessionState;
            } else {
                sessionState2 = sessionState;
                z9 = z18;
            }
            return browserTab.copy(str13, geckoView2, geckoSession2, str10, str11, z10, z11, i5, copyOnWriteArrayList3, copyOnWriteArrayList4, str12, map2, set2, z12, z17, str14, mediaSession2, i6, z14, z15, z16, tapTargetCoords2, i7, j2, str17, str16, str18, z9, sessionState2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        public final CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> component10() {
            return this.sniffedSubtitles;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final String getDetectedPlayerIframeUrl() {
            return this.detectedPlayerIframeUrl;
        }

        public final Map<String, String> component12() {
            return this.detectedPlayerIframeHeaders;
        }

        public final Set<String> component13() {
            return this.attemptedNativeIframes;
        }

        /* JADX INFO: renamed from: component14, reason: from getter */
        public final boolean getIsDesktopMode() {
            return this.isDesktopMode;
        }

        /* JADX INFO: renamed from: component15, reason: from getter */
        public final boolean getManualDesktopOverrideForYouTube() {
            return this.manualDesktopOverrideForYouTube;
        }

        /* JADX INFO: renamed from: component16, reason: from getter */
        public final String getPosterUrl() {
            return this.posterUrl;
        }

        /* JADX INFO: renamed from: component17, reason: from getter */
        public final MediaSession getActiveMediaSession() {
            return this.activeMediaSession;
        }

        /* JADX INFO: renamed from: component18, reason: from getter */
        public final int getNativeMediaDurationSec() {
            return this.nativeMediaDurationSec;
        }

        /* JADX INFO: renamed from: component19, reason: from getter */
        public final boolean getIsPageLoading() {
            return this.isPageLoading;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final GeckoView getGeckoView() {
            return this.geckoView;
        }

        /* JADX INFO: renamed from: component20, reason: from getter */
        public final boolean getHasLoadError() {
            return this.hasLoadError;
        }

        /* JADX INFO: renamed from: component21, reason: from getter */
        public final boolean getIsPageNavReady() {
            return this.isPageNavReady;
        }

        /* JADX INFO: renamed from: component22, reason: from getter */
        public final TapTargetCoords getLastTapTarget() {
            return this.lastTapTarget;
        }

        /* JADX INFO: renamed from: component23, reason: from getter */
        public final int getAutoTapCount() {
            return this.autoTapCount;
        }

        /* JADX INFO: renamed from: component24, reason: from getter */
        public final long getPageSessionId() {
            return this.pageSessionId;
        }

        /* JADX INFO: renamed from: component25, reason: from getter */
        public final String getLastCommittedLocationUrl() {
            return this.lastCommittedLocationUrl;
        }

        /* JADX INFO: renamed from: component26, reason: from getter */
        public final String getStalePageUrlFromPreviousPage() {
            return this.stalePageUrlFromPreviousPage;
        }

        /* JADX INFO: renamed from: component27, reason: from getter */
        public final String getStaleIframeUrlFromPreviousPage() {
            return this.staleIframeUrlFromPreviousPage;
        }

        /* JADX INFO: renamed from: component28, reason: from getter */
        public final boolean getNeedsProcessRecovery() {
            return this.needsProcessRecovery;
        }

        /* JADX INFO: renamed from: component29, reason: from getter */
        public final GeckoSession.SessionState getSavedSessionState() {
            return this.savedSessionState;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final GeckoSession getSession() {
            return this.session;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final boolean getCanGoBack() {
            return this.canGoBack;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final boolean getCanGoForward() {
            return this.canGoForward;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final int getScrollY() {
            return this.scrollY;
        }

        public final CopyOnWriteArrayList<SniffedMedia> component9() {
            return this.sniffedVideos;
        }

        public final BrowserTab copy(String id, GeckoView geckoView, GeckoSession session, String url, String title, boolean canGoBack, boolean canGoForward, int scrollY, CopyOnWriteArrayList<SniffedMedia> sniffedVideos, CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles, String detectedPlayerIframeUrl, Map<String, String> detectedPlayerIframeHeaders, Set<String> attemptedNativeIframes, boolean isDesktopMode, boolean manualDesktopOverrideForYouTube, String posterUrl, MediaSession activeMediaSession, int nativeMediaDurationSec, boolean isPageLoading, boolean hasLoadError, boolean isPageNavReady, TapTargetCoords lastTapTarget, int autoTapCount, long pageSessionId, String lastCommittedLocationUrl, String stalePageUrlFromPreviousPage, String staleIframeUrlFromPreviousPage, boolean needsProcessRecovery, GeckoSession.SessionState savedSessionState) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(geckoView, "geckoView");
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(sniffedVideos, "sniffedVideos");
            Intrinsics.checkNotNullParameter(sniffedSubtitles, "sniffedSubtitles");
            Intrinsics.checkNotNullParameter(detectedPlayerIframeHeaders, "detectedPlayerIframeHeaders");
            Intrinsics.checkNotNullParameter(attemptedNativeIframes, "attemptedNativeIframes");
            Intrinsics.checkNotNullParameter(lastCommittedLocationUrl, "lastCommittedLocationUrl");
            return new BrowserTab(id, geckoView, session, url, title, canGoBack, canGoForward, scrollY, sniffedVideos, sniffedSubtitles, detectedPlayerIframeUrl, detectedPlayerIframeHeaders, attemptedNativeIframes, isDesktopMode, manualDesktopOverrideForYouTube, posterUrl, activeMediaSession, nativeMediaDurationSec, isPageLoading, hasLoadError, isPageNavReady, lastTapTarget, autoTapCount, pageSessionId, lastCommittedLocationUrl, stalePageUrlFromPreviousPage, staleIframeUrlFromPreviousPage, needsProcessRecovery, savedSessionState);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof BrowserTab)) {
                return false;
            }
            BrowserTab browserTab = (BrowserTab) other;
            return Intrinsics.areEqual(this.id, browserTab.id) && Intrinsics.areEqual(this.geckoView, browserTab.geckoView) && Intrinsics.areEqual(this.session, browserTab.session) && Intrinsics.areEqual(this.url, browserTab.url) && Intrinsics.areEqual(this.title, browserTab.title) && this.canGoBack == browserTab.canGoBack && this.canGoForward == browserTab.canGoForward && this.scrollY == browserTab.scrollY && Intrinsics.areEqual(this.sniffedVideos, browserTab.sniffedVideos) && Intrinsics.areEqual(this.sniffedSubtitles, browserTab.sniffedSubtitles) && Intrinsics.areEqual(this.detectedPlayerIframeUrl, browserTab.detectedPlayerIframeUrl) && Intrinsics.areEqual(this.detectedPlayerIframeHeaders, browserTab.detectedPlayerIframeHeaders) && Intrinsics.areEqual(this.attemptedNativeIframes, browserTab.attemptedNativeIframes) && this.isDesktopMode == browserTab.isDesktopMode && this.manualDesktopOverrideForYouTube == browserTab.manualDesktopOverrideForYouTube && Intrinsics.areEqual(this.posterUrl, browserTab.posterUrl) && Intrinsics.areEqual(this.activeMediaSession, browserTab.activeMediaSession) && this.nativeMediaDurationSec == browserTab.nativeMediaDurationSec && this.isPageLoading == browserTab.isPageLoading && this.hasLoadError == browserTab.hasLoadError && this.isPageNavReady == browserTab.isPageNavReady && Intrinsics.areEqual(this.lastTapTarget, browserTab.lastTapTarget) && this.autoTapCount == browserTab.autoTapCount && this.pageSessionId == browserTab.pageSessionId && Intrinsics.areEqual(this.lastCommittedLocationUrl, browserTab.lastCommittedLocationUrl) && Intrinsics.areEqual(this.stalePageUrlFromPreviousPage, browserTab.stalePageUrlFromPreviousPage) && Intrinsics.areEqual(this.staleIframeUrlFromPreviousPage, browserTab.staleIframeUrlFromPreviousPage) && this.needsProcessRecovery == browserTab.needsProcessRecovery && Intrinsics.areEqual(this.savedSessionState, browserTab.savedSessionState);
        }

        public int hashCode() {
            int iHashCode = ((((((((((((((((((this.id.hashCode() * 31) + this.geckoView.hashCode()) * 31) + this.session.hashCode()) * 31) + this.url.hashCode()) * 31) + this.title.hashCode()) * 31) + Boolean.hashCode(this.canGoBack)) * 31) + Boolean.hashCode(this.canGoForward)) * 31) + Integer.hashCode(this.scrollY)) * 31) + this.sniffedVideos.hashCode()) * 31) + this.sniffedSubtitles.hashCode()) * 31;
            String str = this.detectedPlayerIframeUrl;
            int iHashCode2 = (((((((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.detectedPlayerIframeHeaders.hashCode()) * 31) + this.attemptedNativeIframes.hashCode()) * 31) + Boolean.hashCode(this.isDesktopMode)) * 31) + Boolean.hashCode(this.manualDesktopOverrideForYouTube)) * 31;
            String str2 = this.posterUrl;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            MediaSession mediaSession = this.activeMediaSession;
            int iHashCode4 = (((((((((iHashCode3 + (mediaSession == null ? 0 : mediaSession.hashCode())) * 31) + Integer.hashCode(this.nativeMediaDurationSec)) * 31) + Boolean.hashCode(this.isPageLoading)) * 31) + Boolean.hashCode(this.hasLoadError)) * 31) + Boolean.hashCode(this.isPageNavReady)) * 31;
            TapTargetCoords tapTargetCoords = this.lastTapTarget;
            return ((((((((((((((iHashCode4 + (tapTargetCoords == null ? 0 : tapTargetCoords.hashCode())) * 31) + Integer.hashCode(this.autoTapCount)) * 31) + Long.hashCode(this.pageSessionId)) * 31) + this.lastCommittedLocationUrl.hashCode()) * 31) + (this.stalePageUrlFromPreviousPage == null ? 0 : this.stalePageUrlFromPreviousPage.hashCode())) * 31) + (this.staleIframeUrlFromPreviousPage == null ? 0 : this.staleIframeUrlFromPreviousPage.hashCode())) * 31) + Boolean.hashCode(this.needsProcessRecovery)) * 31) + (this.savedSessionState != null ? this.savedSessionState.hashCode() : 0);
        }

        public String toString() {
            return "BrowserTab(id=" + this.id + ", geckoView=" + this.geckoView + ", session=" + this.session + ", url=" + this.url + ", title=" + this.title + ", canGoBack=" + this.canGoBack + ", canGoForward=" + this.canGoForward + ", scrollY=" + this.scrollY + ", sniffedVideos=" + this.sniffedVideos + ", sniffedSubtitles=" + this.sniffedSubtitles + ", detectedPlayerIframeUrl=" + this.detectedPlayerIframeUrl + ", detectedPlayerIframeHeaders=" + this.detectedPlayerIframeHeaders + ", attemptedNativeIframes=" + this.attemptedNativeIframes + ", isDesktopMode=" + this.isDesktopMode + ", manualDesktopOverrideForYouTube=" + this.manualDesktopOverrideForYouTube + ", posterUrl=" + this.posterUrl + ", activeMediaSession=" + this.activeMediaSession + ", nativeMediaDurationSec=" + this.nativeMediaDurationSec + ", isPageLoading=" + this.isPageLoading + ", hasLoadError=" + this.hasLoadError + ", isPageNavReady=" + this.isPageNavReady + ", lastTapTarget=" + this.lastTapTarget + ", autoTapCount=" + this.autoTapCount + ", pageSessionId=" + this.pageSessionId + ", lastCommittedLocationUrl=" + this.lastCommittedLocationUrl + ", stalePageUrlFromPreviousPage=" + this.stalePageUrlFromPreviousPage + ", staleIframeUrlFromPreviousPage=" + this.staleIframeUrlFromPreviousPage + ", needsProcessRecovery=" + this.needsProcessRecovery + ", savedSessionState=" + this.savedSessionState + ")";
        }

        public BrowserTab(String id, GeckoView geckoView, GeckoSession session, String url, String title, boolean z, boolean z2, int i, CopyOnWriteArrayList<SniffedMedia> sniffedVideos, CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles, String str, Map<String, String> detectedPlayerIframeHeaders, Set<String> attemptedNativeIframes, boolean z3, boolean z4, String str2, MediaSession mediaSession, int i2, boolean z5, boolean z6, boolean z7, TapTargetCoords tapTargetCoords, int i3, long j, String lastCommittedLocationUrl, String str3, String str4, boolean z8, GeckoSession.SessionState sessionState) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(geckoView, "geckoView");
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(sniffedVideos, "sniffedVideos");
            Intrinsics.checkNotNullParameter(sniffedSubtitles, "sniffedSubtitles");
            Intrinsics.checkNotNullParameter(detectedPlayerIframeHeaders, "detectedPlayerIframeHeaders");
            Intrinsics.checkNotNullParameter(attemptedNativeIframes, "attemptedNativeIframes");
            Intrinsics.checkNotNullParameter(lastCommittedLocationUrl, "lastCommittedLocationUrl");
            this.id = id;
            this.geckoView = geckoView;
            this.session = session;
            this.url = url;
            this.title = title;
            this.canGoBack = z;
            this.canGoForward = z2;
            this.scrollY = i;
            this.sniffedVideos = sniffedVideos;
            this.sniffedSubtitles = sniffedSubtitles;
            this.detectedPlayerIframeUrl = str;
            this.detectedPlayerIframeHeaders = detectedPlayerIframeHeaders;
            this.attemptedNativeIframes = attemptedNativeIframes;
            this.isDesktopMode = z3;
            this.manualDesktopOverrideForYouTube = z4;
            this.posterUrl = str2;
            this.activeMediaSession = mediaSession;
            this.nativeMediaDurationSec = i2;
            this.isPageLoading = z5;
            this.hasLoadError = z6;
            this.isPageNavReady = z7;
            this.lastTapTarget = tapTargetCoords;
            this.autoTapCount = i3;
            this.pageSessionId = j;
            this.lastCommittedLocationUrl = lastCommittedLocationUrl;
            this.stalePageUrlFromPreviousPage = str3;
            this.staleIframeUrlFromPreviousPage = str4;
            this.needsProcessRecovery = z8;
            this.savedSessionState = sessionState;
        }

        /* JADX WARN: Illegal instructions before constructor call */
        public /* synthetic */ BrowserTab(String str, GeckoView geckoView, GeckoSession geckoSession, String str2, String str3, boolean z, boolean z2, int i, CopyOnWriteArrayList copyOnWriteArrayList, CopyOnWriteArrayList copyOnWriteArrayList2, String str4, Map map, Set set, boolean z3, boolean z4, String str5, MediaSession mediaSession, int i2, boolean z5, boolean z6, boolean z7, TapTargetCoords tapTargetCoords, int i3, long j, String str6, String str7, String str8, boolean z8, GeckoSession.SessionState sessionState, int i4, DefaultConstructorMarker defaultConstructorMarker) {
            String str9;
            Set set2;
            if ((i4 & 1) != 0) {
                String string = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                str9 = string;
            } else {
                str9 = str;
            }
            String str10 = (i4 & 8) != 0 ? "" : str2;
            String str11 = (i4 & 16) != 0 ? "" : str3;
            boolean z9 = (i4 & 32) != 0 ? false : z;
            boolean z10 = (i4 & 64) != 0 ? false : z2;
            int i5 = (i4 & 128) != 0 ? 0 : i;
            CopyOnWriteArrayList copyOnWriteArrayList3 = (i4 & 256) != 0 ? new CopyOnWriteArrayList() : copyOnWriteArrayList;
            CopyOnWriteArrayList copyOnWriteArrayList4 = (i4 & 512) != 0 ? new CopyOnWriteArrayList() : copyOnWriteArrayList2;
            String str12 = (i4 & 1024) != 0 ? null : str4;
            Map mapEmptyMap = (i4 & 2048) != 0 ? MapsKt.emptyMap() : map;
            if ((i4 & 4096) != 0) {
                ConcurrentHashMap.KeySetView keySetViewNewKeySet = ConcurrentHashMap.newKeySet();
                Intrinsics.checkNotNullExpressionValue(keySetViewNewKeySet, "newKeySet(...)");
                set2 = keySetViewNewKeySet;
            } else {
                set2 = set;
            }
            this(str9, geckoView, geckoSession, str10, str11, z9, z10, i5, copyOnWriteArrayList3, copyOnWriteArrayList4, str12, mapEmptyMap, set2, (i4 & 8192) != 0 ? true : z3, (i4 & 16384) != 0 ? false : z4, (32768 & i4) != 0 ? null : str5, (65536 & i4) != 0 ? null : mediaSession, (131072 & i4) != 0 ? 0 : i2, (262144 & i4) != 0 ? true : z5, (524288 & i4) != 0 ? false : z6, (1048576 & i4) != 0 ? false : z7, (2097152 & i4) != 0 ? null : tapTargetCoords, (4194304 & i4) != 0 ? 0 : i3, (8388608 & i4) != 0 ? 0L : j, (16777216 & i4) != 0 ? "" : str6, (33554432 & i4) != 0 ? null : str7, (67108864 & i4) != 0 ? null : str8, (134217728 & i4) != 0 ? false : z8, (i4 & 268435456) != 0 ? null : sessionState);
        }

        public final String getId() {
            return this.id;
        }

        public final GeckoView getGeckoView() {
            return this.geckoView;
        }

        public final GeckoSession getSession() {
            return this.session;
        }

        public final String getUrl() {
            return this.url;
        }

        public final void setUrl(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.url = str;
        }

        public final String getTitle() {
            return this.title;
        }

        public final void setTitle(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.title = str;
        }

        public final boolean getCanGoBack() {
            return this.canGoBack;
        }

        public final void setCanGoBack(boolean z) {
            this.canGoBack = z;
        }

        public final boolean getCanGoForward() {
            return this.canGoForward;
        }

        public final void setCanGoForward(boolean z) {
            this.canGoForward = z;
        }

        public final int getScrollY() {
            return this.scrollY;
        }

        public final void setScrollY(int i) {
            this.scrollY = i;
        }

        public final CopyOnWriteArrayList<SniffedMedia> getSniffedVideos() {
            return this.sniffedVideos;
        }

        public final CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> getSniffedSubtitles() {
            return this.sniffedSubtitles;
        }

        public final String getDetectedPlayerIframeUrl() {
            return this.detectedPlayerIframeUrl;
        }

        public final void setDetectedPlayerIframeUrl(String str) {
            this.detectedPlayerIframeUrl = str;
        }

        public final Map<String, String> getDetectedPlayerIframeHeaders() {
            return this.detectedPlayerIframeHeaders;
        }

        public final void setDetectedPlayerIframeHeaders(Map<String, String> map) {
            Intrinsics.checkNotNullParameter(map, "<set-?>");
            this.detectedPlayerIframeHeaders = map;
        }

        public final Set<String> getAttemptedNativeIframes() {
            return this.attemptedNativeIframes;
        }

        public final boolean isDesktopMode() {
            return this.isDesktopMode;
        }

        public final void setDesktopMode(boolean z) {
            this.isDesktopMode = z;
        }

        public final boolean getManualDesktopOverrideForYouTube() {
            return this.manualDesktopOverrideForYouTube;
        }

        public final void setManualDesktopOverrideForYouTube(boolean z) {
            this.manualDesktopOverrideForYouTube = z;
        }

        public final String getPosterUrl() {
            return this.posterUrl;
        }

        public final void setPosterUrl(String str) {
            this.posterUrl = str;
        }

        public final MediaSession getActiveMediaSession() {
            return this.activeMediaSession;
        }

        public final void setActiveMediaSession(MediaSession mediaSession) {
            this.activeMediaSession = mediaSession;
        }

        public final int getNativeMediaDurationSec() {
            return this.nativeMediaDurationSec;
        }

        public final void setNativeMediaDurationSec(int i) {
            this.nativeMediaDurationSec = i;
        }

        public final boolean isPageLoading() {
            return this.isPageLoading;
        }

        public final void setPageLoading(boolean z) {
            this.isPageLoading = z;
        }

        public final boolean getHasLoadError() {
            return this.hasLoadError;
        }

        public final void setHasLoadError(boolean z) {
            this.hasLoadError = z;
        }

        public final boolean isPageNavReady() {
            return this.isPageNavReady;
        }

        public final void setPageNavReady(boolean z) {
            this.isPageNavReady = z;
        }

        public final TapTargetCoords getLastTapTarget() {
            return this.lastTapTarget;
        }

        public final void setLastTapTarget(TapTargetCoords tapTargetCoords) {
            this.lastTapTarget = tapTargetCoords;
        }

        public final int getAutoTapCount() {
            return this.autoTapCount;
        }

        public final void setAutoTapCount(int i) {
            this.autoTapCount = i;
        }

        public final long getPageSessionId() {
            return this.pageSessionId;
        }

        public final void setPageSessionId(long j) {
            this.pageSessionId = j;
        }

        public final String getLastCommittedLocationUrl() {
            return this.lastCommittedLocationUrl;
        }

        public final void setLastCommittedLocationUrl(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.lastCommittedLocationUrl = str;
        }

        public final String getStalePageUrlFromPreviousPage() {
            return this.stalePageUrlFromPreviousPage;
        }

        public final void setStalePageUrlFromPreviousPage(String str) {
            this.stalePageUrlFromPreviousPage = str;
        }

        public final String getStaleIframeUrlFromPreviousPage() {
            return this.staleIframeUrlFromPreviousPage;
        }

        public final void setStaleIframeUrlFromPreviousPage(String str) {
            this.staleIframeUrlFromPreviousPage = str;
        }

        public final boolean getNeedsProcessRecovery() {
            return this.needsProcessRecovery;
        }

        public final void setNeedsProcessRecovery(boolean z) {
            this.needsProcessRecovery = z;
        }

        public final GeckoSession.SessionState getSavedSessionState() {
            return this.savedSessionState;
        }

        public final void setSavedSessionState(GeckoSession.SessionState sessionState) {
            this.savedSessionState = sessionState;
        }
    }

    public final BrowserTab getCurrentTab() {
        return (BrowserTab) CollectionsKt.getOrNull(this.tabs, this.activeTabIndex);
    }

    public final GeckoView getActiveWebView() {
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null) {
            return currentTab.getGeckoView();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final CopyOnWriteArrayList<SniffedMedia> getSniffedVideoUrls() {
        CopyOnWriteArrayList<SniffedMedia> sniffedVideos;
        BrowserTab currentTab = getCurrentTab();
        return (currentTab == null || (sniffedVideos = currentTab.getSniffedVideos()) == null) ? this.fallbackSniffedVideos : sniffedVideos;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> getSniffedSubtitles() {
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles;
        BrowserTab currentTab = getCurrentTab();
        return (currentTab == null || (sniffedSubtitles = currentTab.getSniffedSubtitles()) == null) ? this.fallbackSniffedSubtitles : sniffedSubtitles;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getDetectedPlayerIframeUrl() {
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null) {
            return currentTab.getDetectedPlayerIframeUrl();
        }
        return null;
    }

    private final void setDetectedPlayerIframeUrl(String str) {
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null) {
            currentTab.setDetectedPlayerIframeUrl(str);
        }
    }

    private final boolean isDesktopMode() {
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null) {
            return currentTab.isDesktopMode();
        }
        return false;
    }

    private final void setDesktopMode(boolean z) {
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null) {
            currentTab.setDesktopMode(z);
        }
    }

    /* JADX INFO: renamed from: isAutoDispatchMode$app_release, reason: from getter */
    public final boolean getIsAutoDispatchMode() {
        return this.isAutoDispatchMode;
    }

    public final void setAutoDispatchMode$app_release(boolean z) {
        this.isAutoDispatchMode = z;
    }

    /* JADX INFO: renamed from: getBypassNativeResolvers$app_release, reason: from getter */
    public final boolean getBypassNativeResolvers() {
        return this.bypassNativeResolvers;
    }

    public final void setBypassNativeResolvers$app_release(boolean z) {
        this.bypassNativeResolvers = z;
    }

    /* JADX INFO: renamed from: getBrowserOrigin$app_release, reason: from getter */
    public final String getBrowserOrigin() {
        return this.browserOrigin;
    }

    public final void setBrowserOrigin$app_release(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.browserOrigin = str;
    }

    /* JADX INFO: renamed from: isMouseModeActive$app_release, reason: from getter */
    public final boolean getIsMouseModeActive() {
        return this.isMouseModeActive;
    }

    public final void setMouseModeActive$app_release(boolean z) {
        this.isMouseModeActive = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideHudRunnable$lambda$0(WebBrowserFragment webBrowserFragment) {
        View view;
        if (!webBrowserFragment.isMouseModeActive || (view = webBrowserFragment.layoutMouseHud) == null) {
            return;
        }
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutMouseHud");
            view = null;
        }
        view.animate().alpha(0.25f).setDuration(400L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void longOkRunnable$lambda$0(final WebBrowserFragment webBrowserFragment) {
        LinearLayout linearLayout = webBrowserFragment.layoutBrowserTabs;
        EditText editText = null;
        if (linearLayout != null) {
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                linearLayout = null;
            }
            if (linearLayout.hasFocus()) {
                return;
            }
        }
        EditText editText2 = webBrowserFragment.etUrl;
        if (editText2 != null) {
            if (editText2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            } else {
                editText = editText2;
            }
            if (editText.hasFocus()) {
                return;
            }
        }
        webBrowserFragment.isLongOkTriggered = true;
        Log.d(webBrowserFragment.TAG, "📺 Kumanda Uzun OK basışı tetiklendi -> Hızlı Menü (Player / Fare) açılıyor");
        FragmentActivity activity = webBrowserFragment.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda75
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.showQuickActionDialog();
                }
            });
        }
    }

    private final String getMobileUserAgent() {
        return (String) this.mobileUserAgent.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String mobileUserAgent_delegate$lambda$0(WebBrowserFragment webBrowserFragment) {
        return BrowserIdentityProfile.INSTANCE.mobileUserAgent(webBrowserFragment.requireContext());
    }

    private final String getEffectiveUserAgent(String url, boolean isDesktopTab) {
        String lowerCase;
        if (isDesktopTab) {
            return BrowserIdentityProfile.INSTANCE.desktopUserAgent();
        }
        if (url != null) {
            lowerCase = url.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "google.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "google.com.tr", false, 2, (Object) null)) {
            return BrowserIdentityProfile.INSTANCE.desktopUserAgent();
        }
        return getMobileUserAgent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getDisplayUrl(String url) {
        String path;
        String str = url;
        String str2 = "";
        if (str == null || StringsKt.isBlank(str) || INSTANCE.isHomePage(url)) {
            return "";
        }
        try {
            Uri uri = Uri.parse(url);
            String host = uri.getHost();
            if (host != null) {
                str2 = host;
            }
            String lowerCase = str2.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if ((StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "google.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "google.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) Constants.MessagePayloadKeys.RESERVED_PREFIX, false, 2, (Object) null)) && (path = uri.getPath()) != null && StringsKt.contains$default((CharSequence) path, (CharSequence) "/search", false, 2, (Object) null)) {
                String queryParameter = uri.getQueryParameter("q");
                String str3 = queryParameter;
                if (str3 != null && !StringsKt.isBlank(str3)) {
                    return queryParameter;
                }
            }
        } catch (Exception unused) {
        }
        return url;
    }

    private final boolean isTvBrowserMode() {
        Context context = getContext();
        return context != null && MainActivity.INSTANCE.isTvDevice(context);
    }

    static /* synthetic */ void enterUrlEditMode$default(WebBrowserFragment webBrowserFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        webBrowserFragment.enterUrlEditMode(z);
    }

    private final void enterUrlEditMode(boolean clear) {
        GeckoView geckoView;
        if (this.etUrl == null) {
            return;
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null && (geckoView = currentTab.getGeckoView()) != null) {
            geckoView.clearFocus();
        }
        this.isUrlEditModeActive = true;
        EditText editText = this.etUrl;
        EditText editText2 = null;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        editText.setCursorVisible(true);
        if (clear) {
            EditText editText3 = this.etUrl;
            if (editText3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText3 = null;
            }
            editText3.setText("");
        } else {
            EditText editText4 = this.etUrl;
            if (editText4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText4 = null;
            }
            Editable text = editText4.getText();
            int length = text != null ? text.length() : 0;
            if (length > 0) {
                EditText editText5 = this.etUrl;
                if (editText5 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                    editText5 = null;
                }
                editText5.setSelection(length);
            }
        }
        EditText editText6 = this.etUrl;
        if (editText6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText6 = null;
        }
        editText6.requestFocus();
        EditText editText7 = this.etUrl;
        if (editText7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
        } else {
            editText2 = editText7;
        }
        editText2.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                WebBrowserFragment.enterUrlEditMode$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void enterUrlEditMode$lambda$0(WebBrowserFragment webBrowserFragment) {
        if (webBrowserFragment.isAdded() && webBrowserFragment.etUrl != null && webBrowserFragment.isUrlEditModeActive) {
            Context context = webBrowserFragment.getContext();
            EditText editText = null;
            Object systemService = context != null ? context.getSystemService("input_method") : null;
            InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
            if (inputMethodManager != null) {
                EditText editText2 = webBrowserFragment.etUrl;
                if (editText2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                } else {
                    editText = editText2;
                }
                inputMethodManager.showSoftInput(editText, 1);
            }
        }
    }

    static /* synthetic */ void exitUrlEditMode$default(WebBrowserFragment webBrowserFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        webBrowserFragment.exitUrlEditMode(z);
    }

    private final void exitUrlEditMode(boolean hideIme) {
        this.isUrlEditModeActive = false;
        if (this.etUrl != null && isTvBrowserMode()) {
            EditText editText = this.etUrl;
            if (editText == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText = null;
            }
            editText.setCursorVisible(false);
        }
        if (hideIme) {
            hideKeyboard();
        }
    }

    public static /* synthetic */ void focusUrlInput$default(WebBrowserFragment webBrowserFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        webBrowserFragment.focusUrlInput(z);
    }

    public final void focusUrlInput(boolean clear) {
        enterUrlEditMode(clear);
    }

    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b-\b\u0087\b\u0018\u00002\u00020\u0001B{\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\u0003\u0012\b\b\u0002\u0010\n\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\f\u001a\u00020\r\u0012\b\b\u0002\u0010\u000e\u001a\u00020\r\u0012\b\b\u0002\u0010\u000f\u001a\u00020\r\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u0011¢\u0006\u0004\b\u0012\u0010\u0013J\t\u0010.\u001a\u00020\u0003HÆ\u0003J\u0015\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\t\u00100\u001a\u00020\u0003HÆ\u0003J\t\u00101\u001a\u00020\bHÆ\u0003J\t\u00102\u001a\u00020\u0003HÆ\u0003J\t\u00103\u001a\u00020\u0003HÆ\u0003J\t\u00104\u001a\u00020\u0003HÆ\u0003J\t\u00105\u001a\u00020\rHÆ\u0003J\t\u00106\u001a\u00020\rHÆ\u0003J\t\u00107\u001a\u00020\rHÆ\u0003J\t\u00108\u001a\u00020\u0011HÆ\u0003J\u0083\u0001\u00109\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\r2\b\b\u0002\u0010\u000f\u001a\u00020\r2\b\b\u0002\u0010\u0010\u001a\u00020\u0011HÆ\u0001J\u0013\u0010:\u001a\u00020\r2\b\u0010;\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010<\u001a\u00020\bHÖ\u0001J\t\u0010=\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R&\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0017\"\u0004\b\u0018\u0010\u0019R\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u0015\"\u0004\b\u001b\u0010\u001cR\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001d\u0010\u001e\"\u0004\b\u001f\u0010 R\u001a\u0010\t\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\u0015\"\u0004\b\"\u0010\u001cR\u001a\u0010\n\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b#\u0010\u0015\"\u0004\b$\u0010\u001cR\u001a\u0010\u000b\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b%\u0010\u0015\"\u0004\b&\u0010\u001cR\u001a\u0010\f\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010'\"\u0004\b(\u0010)R\u001a\u0010\u000e\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010'\"\u0004\b*\u0010)R\u001a\u0010\u000f\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010'\"\u0004\b+\u0010)R\u0011\u0010\u0010\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b,\u0010-¨\u0006>"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;", "", ImagesContract.URL, "", "headers", "", "source", "durationSec", "", "resolution", "formatType", "domain", "isLikelyMainContent", "", "isAdOrPreview", "isValidated", "detectedTimeMs", "", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)V", "getUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "setHeaders", "(Ljava/util/Map;)V", "getSource", "setSource", "(Ljava/lang/String;)V", "getDurationSec", "()I", "setDurationSec", "(I)V", "getResolution", "setResolution", "getFormatType", "setFormatType", "getDomain", "setDomain", "()Z", "setLikelyMainContent", "(Z)V", "setAdOrPreview", "setValidated", "getDetectedTimeMs", "()J", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SniffedMedia {
        public static final int $stable = 8;
        private final long detectedTimeMs;
        private String domain;
        private int durationSec;
        private String formatType;
        private Map<String, String> headers;
        private boolean isAdOrPreview;
        private boolean isLikelyMainContent;
        private boolean isValidated;
        private String resolution;
        private String source;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SniffedMedia copy$default(SniffedMedia sniffedMedia, String str, Map map, String str2, int i, String str3, String str4, String str5, boolean z, boolean z2, boolean z3, long j, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = sniffedMedia.url;
            }
            if ((i2 & 2) != 0) {
                map = sniffedMedia.headers;
            }
            if ((i2 & 4) != 0) {
                str2 = sniffedMedia.source;
            }
            if ((i2 & 8) != 0) {
                i = sniffedMedia.durationSec;
            }
            if ((i2 & 16) != 0) {
                str3 = sniffedMedia.resolution;
            }
            if ((i2 & 32) != 0) {
                str4 = sniffedMedia.formatType;
            }
            if ((i2 & 64) != 0) {
                str5 = sniffedMedia.domain;
            }
            if ((i2 & 128) != 0) {
                z = sniffedMedia.isLikelyMainContent;
            }
            if ((i2 & 256) != 0) {
                z2 = sniffedMedia.isAdOrPreview;
            }
            if ((i2 & 512) != 0) {
                z3 = sniffedMedia.isValidated;
            }
            if ((i2 & 1024) != 0) {
                j = sniffedMedia.detectedTimeMs;
            }
            long j2 = j;
            boolean z4 = z2;
            boolean z5 = z3;
            String str6 = str5;
            boolean z6 = z;
            String str7 = str3;
            String str8 = str4;
            return sniffedMedia.copy(str, map, str2, i, str7, str8, str6, z6, z4, z5, j2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final boolean getIsValidated() {
            return this.isValidated;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final long getDetectedTimeMs() {
            return this.detectedTimeMs;
        }

        public final Map<String, String> component2() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSource() {
            return this.source;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getDurationSec() {
            return this.durationSec;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getResolution() {
            return this.resolution;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getFormatType() {
            return this.formatType;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getDomain() {
            return this.domain;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final boolean getIsLikelyMainContent() {
            return this.isLikelyMainContent;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final boolean getIsAdOrPreview() {
            return this.isAdOrPreview;
        }

        public final SniffedMedia copy(String url, Map<String, String> headers, String source, int durationSec, String resolution, String formatType, String domain, boolean isLikelyMainContent, boolean isAdOrPreview, boolean isValidated, long detectedTimeMs) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(source, "source");
            Intrinsics.checkNotNullParameter(resolution, "resolution");
            Intrinsics.checkNotNullParameter(formatType, "formatType");
            Intrinsics.checkNotNullParameter(domain, "domain");
            return new SniffedMedia(url, headers, source, durationSec, resolution, formatType, domain, isLikelyMainContent, isAdOrPreview, isValidated, detectedTimeMs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SniffedMedia)) {
                return false;
            }
            SniffedMedia sniffedMedia = (SniffedMedia) other;
            return Intrinsics.areEqual(this.url, sniffedMedia.url) && Intrinsics.areEqual(this.headers, sniffedMedia.headers) && Intrinsics.areEqual(this.source, sniffedMedia.source) && this.durationSec == sniffedMedia.durationSec && Intrinsics.areEqual(this.resolution, sniffedMedia.resolution) && Intrinsics.areEqual(this.formatType, sniffedMedia.formatType) && Intrinsics.areEqual(this.domain, sniffedMedia.domain) && this.isLikelyMainContent == sniffedMedia.isLikelyMainContent && this.isAdOrPreview == sniffedMedia.isAdOrPreview && this.isValidated == sniffedMedia.isValidated && this.detectedTimeMs == sniffedMedia.detectedTimeMs;
        }

        public int hashCode() {
            return (((((((((((((((((((this.url.hashCode() * 31) + this.headers.hashCode()) * 31) + this.source.hashCode()) * 31) + Integer.hashCode(this.durationSec)) * 31) + this.resolution.hashCode()) * 31) + this.formatType.hashCode()) * 31) + this.domain.hashCode()) * 31) + Boolean.hashCode(this.isLikelyMainContent)) * 31) + Boolean.hashCode(this.isAdOrPreview)) * 31) + Boolean.hashCode(this.isValidated)) * 31) + Long.hashCode(this.detectedTimeMs);
        }

        public String toString() {
            return "SniffedMedia(url=" + this.url + ", headers=" + this.headers + ", source=" + this.source + ", durationSec=" + this.durationSec + ", resolution=" + this.resolution + ", formatType=" + this.formatType + ", domain=" + this.domain + ", isLikelyMainContent=" + this.isLikelyMainContent + ", isAdOrPreview=" + this.isAdOrPreview + ", isValidated=" + this.isValidated + ", detectedTimeMs=" + this.detectedTimeMs + ")";
        }

        public SniffedMedia(String url, Map<String, String> headers, String source, int i, String resolution, String formatType, String domain, boolean z, boolean z2, boolean z3, long j) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(source, "source");
            Intrinsics.checkNotNullParameter(resolution, "resolution");
            Intrinsics.checkNotNullParameter(formatType, "formatType");
            Intrinsics.checkNotNullParameter(domain, "domain");
            this.url = url;
            this.headers = headers;
            this.source = source;
            this.durationSec = i;
            this.resolution = resolution;
            this.formatType = formatType;
            this.domain = domain;
            this.isLikelyMainContent = z;
            this.isAdOrPreview = z2;
            this.isValidated = z3;
            this.detectedTimeMs = j;
        }

        public /* synthetic */ SniffedMedia(String str, Map map, String str2, int i, String str3, String str4, String str5, boolean z, boolean z2, boolean z3, long j, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, map, str2, (i2 & 8) != 0 ? 0 : i, (i2 & 16) != 0 ? "" : str3, (i2 & 32) != 0 ? "Video" : str4, (i2 & 64) != 0 ? "" : str5, (i2 & 128) != 0 ? false : z, (i2 & 256) != 0 ? false : z2, (i2 & 512) != 0 ? false : z3, (i2 & 1024) != 0 ? System.currentTimeMillis() : j);
        }

        public final String getUrl() {
            return this.url;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final void setHeaders(Map<String, String> map) {
            Intrinsics.checkNotNullParameter(map, "<set-?>");
            this.headers = map;
        }

        public final String getSource() {
            return this.source;
        }

        public final void setSource(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.source = str;
        }

        public final int getDurationSec() {
            return this.durationSec;
        }

        public final void setDurationSec(int i) {
            this.durationSec = i;
        }

        public final String getResolution() {
            return this.resolution;
        }

        public final void setResolution(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.resolution = str;
        }

        public final String getFormatType() {
            return this.formatType;
        }

        public final void setFormatType(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.formatType = str;
        }

        public final String getDomain() {
            return this.domain;
        }

        public final void setDomain(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.domain = str;
        }

        public final boolean isLikelyMainContent() {
            return this.isLikelyMainContent;
        }

        public final void setLikelyMainContent(boolean z) {
            this.isLikelyMainContent = z;
        }

        public final boolean isAdOrPreview() {
            return this.isAdOrPreview;
        }

        public final void setAdOrPreview(boolean z) {
            this.isAdOrPreview = z;
        }

        public final boolean isValidated() {
            return this.isValidated;
        }

        public final void setValidated(boolean z) {
            this.isValidated = z;
        }

        public final long getDetectedTimeMs() {
            return this.detectedTimeMs;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit extensionListener$lambda$0(WebBrowserFragment webBrowserFragment, JSONObject json) {
        Intrinsics.checkNotNullParameter(json, "json");
        webBrowserFragment.handleGhostExtensionEvent(json);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean shouldInterceptYouTubeIdNow(String videoId) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (Intrinsics.areEqual(videoId, this.lastInterceptedYouTubeId) && jElapsedRealtime - this.lastInterceptedYouTubeTs < 1800) {
            return false;
        }
        this.lastInterceptedYouTubeId = videoId;
        this.lastInterceptedYouTubeTs = jElapsedRealtime;
        return true;
    }

    private final boolean isYouTubeWebUrl(String url) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            String host = Uri.parse(url).getHost();
            if (host == null) {
                host = "";
            }
            objM11376constructorimpl = Result.m11376constructorimpl(host);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return YouTubeHelper.INSTANCE.isYouTubeHost((String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? "" : objM11376constructorimpl));
    }

    private final String toLightweightYouTubeUrl(String url) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(url));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String lowerCase = null;
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Uri uri = (Uri) objM11376constructorimpl;
        if (uri != null) {
            String host = uri.getHost();
            if (host != null) {
                lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            }
            if (lowerCase == null) {
                lowerCase = "";
            }
            if (Intrinsics.areEqual(lowerCase, "www.youtube.com") || Intrinsics.areEqual(lowerCase, "youtube.com")) {
                String string = uri.buildUpon().authority("m.youtube.com").build().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                return string;
            }
        }
        return url;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String normalizePageComparisonUrl(String rawUrl) {
        return INSTANCE.normalizePageComparisonUrl$app_release(rawUrl);
    }

    private final String normalizeUrlPathKey(String rawUrl) {
        return INSTANCE.normalizeUrlPathKey$app_release(rawUrl);
    }

    private final boolean isEmbedOrPlayerUrl(String rawUrl) {
        String lowerCase;
        if (rawUrl != null) {
            lowerCase = rawUrl.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str = lowerCase;
        if (StringsKt.isBlank(str)) {
            return false;
        }
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/player", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/iframe", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "closeload", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidvid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "molystream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "hdfilmcehennemi.mobi", false, 2, (Object) null);
    }

    static /* synthetic */ void resetTabMediaState$default(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, String str, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = true;
        }
        webBrowserFragment.resetTabMediaState(browserTab, str, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void resetTabMediaState(BrowserTab tab, String newUrl, boolean resetExtensionSession) {
        tab.setPageSessionId(tab.getPageSessionId() + 1);
        String strNormalizeUrlPathKey = normalizeUrlPathKey(newUrl);
        String strNormalizeUrlPathKey2 = normalizeUrlPathKey(tab.getUrl());
        if (!StringsKt.isBlank(strNormalizeUrlPathKey) && !StringsKt.isBlank(strNormalizeUrlPathKey2) && !Intrinsics.areEqual(strNormalizeUrlPathKey, strNormalizeUrlPathKey2)) {
            tab.setStalePageUrlFromPreviousPage(tab.getUrl());
            String detectedPlayerIframeUrl = tab.getDetectedPlayerIframeUrl();
            if (detectedPlayerIframeUrl == null || StringsKt.isBlank(detectedPlayerIframeUrl)) {
                detectedPlayerIframeUrl = null;
            }
            tab.setStaleIframeUrlFromPreviousPage(detectedPlayerIframeUrl);
        }
        tab.getSniffedVideos().clear();
        tab.getSniffedSubtitles().clear();
        tab.setDetectedPlayerIframeUrl(null);
        tab.setDetectedPlayerIframeHeaders(MapsKt.emptyMap());
        tab.getAttemptedNativeIframes().clear();
        tab.setLastTapTarget(null);
        tab.setAutoTapCount(0);
        tab.setNativeMediaDurationSec(0);
        resolvingIframes.clear();
        if (!this.isIncognitoMode && !this.isAutoDispatchMode) {
            savedSniffedVideos.clear();
            savedSniffedSubtitles.clear();
        }
        if (resetExtensionSession) {
            GhostGeckoRuntimeManager.INSTANCE.resetExtensionSession();
        }
    }

    private final boolean isStaleEventFromOtherPage(BrowserTab tab, String eventPageUrl, String eventOriginOrIframeUrl) {
        return INSTANCE.isStaleBrowserEvent$app_release(tab.getUrl(), tab.getDetectedPlayerIframeUrl(), tab.getStalePageUrlFromPreviousPage(), tab.getStaleIframeUrlFromPreviousPage(), eventPageUrl, eventOriginOrIframeUrl);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final void handleGhostExtensionEvent(final JSONObject json) {
        String strOptString;
        FragmentActivity activity;
        BrowserTab currentTab;
        FragmentActivity activity2;
        FragmentActivity activity3;
        Map<String, String> mapEmptyMap;
        if (!isAdded() || isHidden() || (strOptString = json.optString("type", "")) == null) {
            return;
        }
        String str = null;
        int i = 0;
        switch (strOptString.hashCode()) {
            case -1660300133:
                if (strOptString.equals("subtitle_found")) {
                    String strOptString2 = json.optString(ImagesContract.URL, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                    final String string = StringsKt.trim((CharSequence) strOptString2).toString();
                    if (!StringsKt.isBlank(string)) {
                        String strOptString3 = json.optString("lang", "");
                        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                        final String string2 = StringsKt.trim((CharSequence) strOptString3).toString();
                        String strOptString4 = json.optString(Constants.ScionAnalytics.PARAM_LABEL, "");
                        Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                        final String string3 = StringsKt.trim((CharSequence) strOptString4).toString();
                        final BrowserTab currentTab2 = getCurrentTab();
                        if (currentTab2 != null) {
                            final long pageSessionId = currentTab2.getPageSessionId();
                            FragmentActivity activity4 = getActivity();
                            if (activity4 != null) {
                                activity4.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda55
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        WebBrowserFragment.handleGhostExtensionEvent$lambda$4(this.f$0, currentTab2, pageSessionId, string, string3, string2);
                                    }
                                });
                            }
                            break;
                        }
                    }
                }
                break;
            case -1421763007:
                if (strOptString.equals("ui_action")) {
                    String strOptString5 = json.optString("action", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                    String string4 = StringsKt.trim((CharSequence) strOptString5).toString();
                    int iHashCode = string4.hashCode();
                    if (iHashCode == -2108735034) {
                        if (string4.equals("focus_bottom_bar") && (activity = getActivity()) != null) {
                            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda57
                                @Override // java.lang.Runnable
                                public final void run() {
                                    WebBrowserFragment.handleGhostExtensionEvent$lambda$9(this.f$0);
                                }
                            });
                        }
                    } else if (iHashCode == 476790663) {
                        if (string4.equals("nav_ready") && (currentTab = getCurrentTab()) != null) {
                            currentTab.setPageNavReady(true);
                            currentTab.setHasLoadError(false);
                        }
                    } else if (iHashCode == 2073976258 && string4.equals("focus_top_bar") && (activity2 = getActivity()) != null) {
                        activity2.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda56
                            @Override // java.lang.Runnable
                            public final void run() {
                                WebBrowserFragment.handleGhostExtensionEvent$lambda$8(this.f$0);
                            }
                        });
                    }
                    break;
                }
                break;
            case -1096326739:
                if (strOptString.equals("tap_target")) {
                    final float fOptDouble = (float) json.optDouble("x", -1.0d);
                    final float fOptDouble2 = (float) json.optDouble("y", -1.0d);
                    final float fOptDouble3 = (float) json.optDouble("vw", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE);
                    final float fOptDouble4 = (float) json.optDouble("vh", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE);
                    final String strOptString6 = json.optString("reason", "player_visual_play");
                    if (!Intrinsics.areEqual(strOptString6, "viewport_center_fallback")) {
                        if (fOptDouble >= 0.0f && fOptDouble2 >= 0.0f && fOptDouble3 > 0.0f && fOptDouble4 > 0.0f && (activity3 = getActivity()) != null) {
                            activity3.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda59
                                @Override // java.lang.Runnable
                                public final void run() {
                                    WebBrowserFragment.handleGhostExtensionEvent$lambda$15(this.f$0, fOptDouble, fOptDouble2, fOptDouble3, fOptDouble4, strOptString6);
                                }
                            });
                        }
                        break;
                    }
                }
                break;
            case -869070610:
                if (strOptString.equals("yt_open")) {
                    String strOptString7 = json.optString("videoId", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
                    String string5 = StringsKt.trim((CharSequence) strOptString7).toString();
                    String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(string5);
                    if (strExtractVideoId != null) {
                        string5 = strExtractVideoId;
                    }
                    int i2 = 11;
                    if (string5.length() == 11) {
                        String strOptString8 = json.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                        Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                        String string6 = StringsKt.trim((CharSequence) strOptString8).toString();
                        if (StringsKt.isBlank(string6)) {
                            string6 = null;
                        }
                        final String str2 = string6;
                        String strOptString9 = json.optString("channelName", "");
                        Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                        String string7 = StringsKt.trim((CharSequence) strOptString9).toString();
                        final String str3 = StringsKt.isBlank(string7) ? null : string7;
                        final ArrayList arrayList = new ArrayList();
                        JSONArray jSONArrayOptJSONArray = json.optJSONArray("queue");
                        if (jSONArrayOptJSONArray != null) {
                            int length = jSONArrayOptJSONArray.length();
                            while (i < length) {
                                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                                if (jSONObjectOptJSONObject != null) {
                                    String strOptString10 = jSONObjectOptJSONObject.optString("videoId", "");
                                    Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
                                    String string8 = StringsKt.trim((CharSequence) strOptString10).toString();
                                    if (string8.length() == i2) {
                                        String strOptString11 = jSONObjectOptJSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                                        Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
                                        String string9 = StringsKt.trim((CharSequence) strOptString11).toString();
                                        String strOptString12 = jSONObjectOptJSONObject.optString("channelName", "");
                                        Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
                                        arrayList.add(new YouTubeQueueItem(string8, string9, StringsKt.trim((CharSequence) strOptString12).toString()));
                                    }
                                }
                                i++;
                                i2 = 11;
                            }
                        }
                        FragmentActivity activity5 = getActivity();
                        if (activity5 != null) {
                            final String str4 = string5;
                            activity5.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda58
                                @Override // java.lang.Runnable
                                public final void run() {
                                    WebBrowserFragment.handleGhostExtensionEvent$lambda$14(this.f$0, str4, str2, str3, arrayList);
                                }
                            });
                        }
                        break;
                    }
                }
                break;
            case -6623385:
                if (strOptString.equals("media_found")) {
                    String strOptString13 = json.optString(ImagesContract.URL, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString13, "optString(...)");
                    final String string10 = StringsKt.trim((CharSequence) strOptString13).toString();
                    if (!StringsKt.isBlank(string10)) {
                        final String strOptString14 = json.optString("source", "gecko_webrequest");
                        final int iOptInt = json.optInt("durationSec", 0);
                        final String strOptString15 = json.optString("resolution", "");
                        String strOptString16 = json.optString("documentUrl", "");
                        if (StringsKt.isBlank(strOptString16)) {
                            strOptString16 = json.optString("pageUrl", "");
                        }
                        String str5 = strOptString16;
                        String strOptString17 = json.optString("originUrl", "");
                        if (StringsKt.isBlank(strOptString17)) {
                            strOptString17 = json.optString("frameUrl", "");
                        }
                        String str6 = strOptString17;
                        final LinkedHashMap linkedHashMap = new LinkedHashMap();
                        JSONObject jSONObjectOptJSONObject2 = json.optJSONObject("headers");
                        if (jSONObjectOptJSONObject2 != null) {
                            Iterator<String> itKeys = jSONObjectOptJSONObject2.keys();
                            while (itKeys.hasNext()) {
                                String next = itKeys.next();
                                String strOptString18 = jSONObjectOptJSONObject2.optString(next, "");
                                Intrinsics.checkNotNull(strOptString18);
                                if (!StringsKt.isBlank(strOptString18)) {
                                    linkedHashMap.put(next, strOptString18);
                                }
                            }
                        }
                        Intrinsics.checkNotNull(str5);
                        Intrinsics.checkNotNull(str6);
                        final BrowserTab browserTabFindMatchingTab = findMatchingTab(str5, str6);
                        if (browserTabFindMatchingTab != null || (browserTabFindMatchingTab = getCurrentTab()) != null) {
                            if (!isStaleEventFromOtherPage(browserTabFindMatchingTab, str5, str6)) {
                                final long pageSessionId2 = browserTabFindMatchingTab.getPageSessionId();
                                final JSONArray jSONArrayOptJSONArray2 = json.optJSONArray("subtitles");
                                FragmentActivity activity6 = getActivity();
                                if (activity6 != null) {
                                    activity6.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda54
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            WebBrowserFragment.handleGhostExtensionEvent$lambda$3(this.f$0, browserTabFindMatchingTab, pageSessionId2, jSONArrayOptJSONArray2, json, iOptInt, string10, linkedHashMap, strOptString14, strOptString15);
                                        }
                                    });
                                }
                            } else {
                                Log.d(this.TAG, "🚫 [GeckoBrowser] Eski sayfadan/iframe'den kalan medya akışı yoksayıldı (" + str6 + "): " + StringsKt.take(string10, 120));
                            }
                        }
                        break;
                    }
                }
                break;
            case 71269821:
                if (strOptString.equals("iframe_detected")) {
                    String strOptString19 = json.optString(ImagesContract.URL, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString19, "optString(...)");
                    String string11 = StringsKt.trim((CharSequence) strOptString19).toString();
                    String strOptString20 = json.optString("parentUrl", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString20, "optString(...)");
                    String string12 = StringsKt.trim((CharSequence) strOptString20).toString();
                    if (StringsKt.startsWith$default(string11, "//", false, 2, (Object) null)) {
                        string11 = "https:" + string11;
                    }
                    BrowserTab browserTabFindMatchingTab2 = findMatchingTab(string12, string12);
                    if (browserTabFindMatchingTab2 != null || (browserTabFindMatchingTab2 = getCurrentTab()) != null) {
                        if (!isStaleEventFromOtherPage(browserTabFindMatchingTab2, string12, string11)) {
                            String url = browserTabFindMatchingTab2.getUrl();
                            if (!StringsKt.isBlank(url)) {
                                string12 = url;
                            }
                            String str7 = string12;
                            JSONObject jSONObjectOptJSONObject3 = json.optJSONObject("headers");
                            if (jSONObjectOptJSONObject3 != null) {
                                Map mapCreateMapBuilder = MapsKt.createMapBuilder();
                                Iterator<String> itKeys2 = jSONObjectOptJSONObject3.keys();
                                while (itKeys2.hasNext()) {
                                    String next2 = itKeys2.next();
                                    String strOptString21 = jSONObjectOptJSONObject3.optString(next2, "");
                                    Intrinsics.checkNotNullExpressionValue(strOptString21, "optString(...)");
                                    String string13 = StringsKt.trim((CharSequence) strOptString21).toString();
                                    Intrinsics.checkNotNull(next2);
                                    if (!StringsKt.isBlank(next2) && !StringsKt.isBlank(string13)) {
                                        mapCreateMapBuilder.put(next2, string13);
                                    }
                                }
                                mapEmptyMap = MapsKt.build(mapCreateMapBuilder);
                            } else {
                                mapEmptyMap = MapsKt.emptyMap();
                            }
                            if (isValidPlayerIframeCandidate(string11, str7)) {
                                String detectedPlayerIframeUrl = browserTabFindMatchingTab2.getDetectedPlayerIframeUrl();
                                String str8 = detectedPlayerIframeUrl;
                                if (str8 == null || StringsKt.isBlank(str8) || scoreBrowserIframeCandidate(string11, str7) >= scoreBrowserIframeCandidate(detectedPlayerIframeUrl, str7)) {
                                    browserTabFindMatchingTab2.setDetectedPlayerIframeUrl(string11);
                                    browserTabFindMatchingTab2.setDetectedPlayerIframeHeaders(mapEmptyMap);
                                    Log.d(this.TAG, "🎯 [GeckoBrowser] Gömülü player iframe yakalandı: " + string11);
                                }
                                if (!StringsKt.isBlank(str7) && !Intrinsics.areEqual(str7, "about:blank")) {
                                    str = str7;
                                }
                                if (str == null) {
                                    str = string11;
                                }
                                tryResolveDetectedIframeAsync(string11, str, mapEmptyMap);
                            }
                        } else {
                            Log.d(this.TAG, "🚫 [GeckoBrowser] Eski sayfadan kalan iframe yoksayıldı (parent=" + string12 + "): " + string11);
                        }
                    }
                    break;
                }
                break;
            case 883666357:
                if (strOptString.equals("page_meta")) {
                    String strOptString22 = json.optString("pageUrl", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString22, "optString(...)");
                    String string14 = StringsKt.trim((CharSequence) strOptString22).toString();
                    String strOptString23 = json.optString("posterUrl", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString23, "optString(...)");
                    String string15 = StringsKt.trim((CharSequence) strOptString23).toString();
                    if (!StringsKt.isBlank(string15)) {
                        BrowserTab browserTabFindMatchingTab3 = findMatchingTab(string14, string14);
                        if (browserTabFindMatchingTab3 == null) {
                            browserTabFindMatchingTab3 = getCurrentTab();
                        }
                        if (browserTabFindMatchingTab3 != null) {
                            browserTabFindMatchingTab3.setPosterUrl(string15);
                        }
                    }
                    break;
                }
                break;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:13:0x0023  */
    public static final void handleGhostExtensionEvent$lambda$3(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, long j, JSONArray jSONArray, JSONObject jSONObject, int i, String str, Map map, String str2, String str3) {
        if (webBrowserFragment.isAdded() && browserTab.getPageSessionId() == j) {
            if (jSONArray != null) {
                int length = jSONArray.length();
                for (int i2 = 0; i2 < length; i2++) {
                    JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
                    if (jSONObjectOptJSONObject != null) {
                        String strOptString = jSONObjectOptJSONObject.optString(ImagesContract.URL, "");
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        String string = StringsKt.trim((CharSequence) strOptString).toString();
                        if (!StringsKt.isBlank(string)) {
                            String strOptString2 = jSONObjectOptJSONObject.optString("lang", "");
                            Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                            String string2 = StringsKt.trim((CharSequence) strOptString2).toString();
                            String strOptString3 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL, "");
                            Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                            webBrowserFragment.addSniffedSubtitleRaw(string, StringsKt.trim((CharSequence) strOptString3).toString(), string2, browserTab);
                        }
                    }
                }
            }
            String strOptString4 = jSONObject.optString("format", "");
            int nativeMediaDurationSec = i > 0 ? i : browserTab.getNativeMediaDurationSec();
            Intrinsics.checkNotNull(str2);
            Intrinsics.checkNotNull(str3);
            Intrinsics.checkNotNull(strOptString4);
            webBrowserFragment.addSniffedMedia(str, map, str2, nativeMediaDurationSec, str3, strOptString4, browserTab);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleGhostExtensionEvent$lambda$4(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, long j, String str, String str2, String str3) {
        if (webBrowserFragment.isAdded() && browserTab.getPageSessionId() == j) {
            webBrowserFragment.addSniffedSubtitleRaw(str, str2, str3, browserTab);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleGhostExtensionEvent$lambda$8(WebBrowserFragment webBrowserFragment) {
        GeckoView geckoView;
        if (webBrowserFragment.isAdded()) {
            BrowserTab currentTab = webBrowserFragment.getCurrentTab();
            if (currentTab != null && (geckoView = currentTab.getGeckoView()) != null) {
                geckoView.clearFocus();
            }
            if (webBrowserFragment.requestDownloadStripFocus()) {
                return;
            }
            LinearLayout linearLayout = webBrowserFragment.layoutShortcutChips;
            ImageButton imageButton = null;
            LinearLayout linearLayout2 = null;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                linearLayout = null;
            }
            if (linearLayout.getChildCount() > 0) {
                LinearLayout linearLayout3 = webBrowserFragment.layoutShortcutChips;
                if (linearLayout3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                } else {
                    linearLayout2 = linearLayout3;
                }
                linearLayout2.getChildAt(0).requestFocus();
                return;
            }
            ImageButton imageButton2 = webBrowserFragment.btnHome;
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnHome");
            } else {
                imageButton = imageButton2;
            }
            imageButton.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleGhostExtensionEvent$lambda$9(WebBrowserFragment webBrowserFragment) {
        if (webBrowserFragment.isAdded()) {
            FragmentActivity activity = webBrowserFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                mainActivity.requestBottomNavFocus();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleGhostExtensionEvent$lambda$14(WebBrowserFragment webBrowserFragment, String str, String str2, String str3, List list) {
        if (webBrowserFragment.isAdded() && webBrowserFragment.shouldInterceptYouTubeIdNow(str)) {
            webBrowserFragment.openYouTubePlayer(str, str2, str3, list);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleGhostExtensionEvent$lambda$15(WebBrowserFragment webBrowserFragment, float f, float f2, float f3, float f4, String str) {
        BrowserTab currentTab;
        if (webBrowserFragment.isAdded() && (currentTab = webBrowserFragment.getCurrentTab()) != null) {
            currentTab.setLastTapTarget(new TapTargetCoords(f, f2, f3, f4));
            CopyOnWriteArrayList<SniffedMedia> sniffedVideos = currentTab.getSniffedVideos();
            if (!(sniffedVideos instanceof Collection) || !sniffedVideos.isEmpty()) {
                Iterator<T> it = sniffedVideos.iterator();
                while (it.hasNext()) {
                    if (!((SniffedMedia) it.next()).isAdOrPreview()) {
                        return;
                    }
                }
            }
            if (currentTab.getAutoTapCount() >= 2) {
                return;
            }
            currentTab.setAutoTapCount(currentTab.getAutoTapCount() + 1);
            Intrinsics.checkNotNull(str);
            webBrowserFragment.dispatchHardwareTapOnBrowserGeckoView(f, f2, f3, f4, str);
        }
    }

    private final void dispatchHardwareTapOnBrowserGeckoView(float cssX, float cssY, float viewportW, float viewportH, final String reason) {
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null) {
            return;
        }
        final GeckoView geckoView = currentTab.getGeckoView();
        Integer numValueOf = Integer.valueOf(geckoView.getWidth());
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        int iIntValue = numValueOf != null ? numValueOf.intValue() : getResources().getDisplayMetrics().widthPixels;
        Integer numValueOf2 = Integer.valueOf(geckoView.getHeight());
        Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
        int iIntValue2 = num != null ? num.intValue() : getResources().getDisplayMetrics().heightPixels;
        final float fCoerceIn = RangesKt.coerceIn((cssX / viewportW) * iIntValue, 10.0f, iIntValue - 10);
        final float fCoerceIn2 = RangesKt.coerceIn((cssY / viewportH) * iIntValue2, 10.0f, iIntValue2 - 10);
        final long jUptimeMillis = SystemClock.uptimeMillis();
        MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, fCoerceIn, fCoerceIn2, 0);
        geckoView.dispatchTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
        this.mainHandler.postDelayed(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda108
            @Override // java.lang.Runnable
            public final void run() {
                WebBrowserFragment.dispatchHardwareTapOnBrowserGeckoView$lambda$2(jUptimeMillis, fCoerceIn, fCoerceIn2, geckoView, this, reason);
            }
        }, 60L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void dispatchHardwareTapOnBrowserGeckoView$lambda$2(long j, float f, float f2, GeckoView geckoView, WebBrowserFragment webBrowserFragment, String str) {
        MotionEvent motionEventObtain = MotionEvent.obtain(j, SystemClock.uptimeMillis(), 1, f, f2, 0);
        geckoView.dispatchTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
        Log.d(webBrowserFragment.TAG, "👆 [GeckoBrowser] Video oynatıcı otomatik dokunma tetiklendi (" + str + "): (" + f + ", " + f2 + ")");
    }

    /* JADX WARN: Code duplicated, block: B:55:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:58:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:61:0x0108  */
    /* JADX WARN: Code duplicated, block: B:68:0x011f  */
    /* JADX WARN: Code duplicated, block: B:76:0x0136 A[RETURN] */
    private final BrowserTab findMatchingTab(String docUrl, String originUrl) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Object objM11376constructorimpl3;
        BrowserTab browserTab;
        Object objM11376constructorimpl4;
        String str;
        String host;
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            objM11376constructorimpl = Result.m11376constructorimpl(CollectionsKt.toList(this.tabs));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = listEmptyList;
        }
        List list = (List) objM11376constructorimpl;
        Object obj = null;
        if (list.isEmpty()) {
            return null;
        }
        BrowserTab browserTab2 = (BrowserTab) CollectionsKt.getOrNull(list, this.activeTabIndex);
        if (browserTab2 == null) {
            browserTab2 = (BrowserTab) CollectionsKt.lastOrNull(list);
        }
        if (browserTab2 == null || ((StringsKt.isBlank(docUrl) || !StringsKt.equals(browserTab2.getUrl(), docUrl, true)) && (StringsKt.isBlank(originUrl) || !StringsKt.equals(browserTab2.getUrl(), originUrl, true)))) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment2 = this;
                String host2 = Uri.parse(docUrl).getHost();
                if (host2 == null) {
                    host2 = "";
                }
                objM11376constructorimpl2 = Result.m11376constructorimpl(host2);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = "";
            }
            String str2 = (String) objM11376constructorimpl2;
            if (!StringsKt.isBlank(str2)) {
                if (browserTab2 != null) {
                    try {
                        Result.Companion companion5 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment3 = this;
                        String host3 = Uri.parse(browserTab2.getUrl()).getHost();
                        if (host3 == null) {
                            host3 = "";
                        }
                        objM11376constructorimpl3 = Result.m11376constructorimpl(host3);
                    } catch (Throwable th3) {
                        Result.Companion companion6 = Result.INSTANCE;
                        objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                    }
                    if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
                        objM11376constructorimpl3 = "";
                    }
                    String str3 = (String) objM11376constructorimpl3;
                    if (StringsKt.isBlank(str3) || !isSameDomain(str3, str2)) {
                        for (Object obj2 : list) {
                            BrowserTab browserTab3 = (BrowserTab) obj2;
                            try {
                                Result.Companion companion7 = Result.INSTANCE;
                                WebBrowserFragment webBrowserFragment4 = this;
                                host = Uri.parse(browserTab3.getUrl()).getHost();
                                if (host == null) {
                                    host = "";
                                }
                                objM11376constructorimpl4 = Result.m11376constructorimpl(host);
                            } catch (Throwable th4) {
                                Result.Companion companion8 = Result.INSTANCE;
                                objM11376constructorimpl4 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
                            }
                            if (Result.m11382isFailureimpl(objM11376constructorimpl4)) {
                                objM11376constructorimpl4 = "";
                            }
                            str = (String) objM11376constructorimpl4;
                            if (StringsKt.isBlank(str) && isSameDomain(str, str2)) {
                                obj = obj2;
                                break;
                            }
                        }
                        browserTab = (BrowserTab) obj;
                        if (browserTab != null) {
                            return browserTab;
                        }
                    }
                } else {
                    while (r8.hasNext()) {
                        BrowserTab browserTab4 = (BrowserTab) obj2;
                        Result.Companion companion9 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment5 = this;
                        host = Uri.parse(browserTab4.getUrl()).getHost();
                        if (host == null) {
                            host = "";
                        }
                        objM11376constructorimpl4 = Result.m11376constructorimpl(host);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl4)) {
                            objM11376constructorimpl4 = "";
                        }
                        str = (String) objM11376constructorimpl4;
                        if (StringsKt.isBlank(str)) {
                        }
                    }
                    browserTab = (BrowserTab) obj;
                    if (browserTab != null) {
                        return browserTab;
                    }
                }
            }
        }
        return browserTab2;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        return inflater.inflate(R.layout.fragment_web_browser, container, false);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x018d  */
    /* JADX WARN: Code duplicated, block: B:102:0x0190  */
    /* JADX WARN: Code duplicated, block: B:107:0x019f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:108:0x01a1  */
    /* JADX WARN: Code duplicated, block: B:109:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:111:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:114:0x01b2  */
    /* JADX WARN: Code duplicated, block: B:115:0x01be  */
    /* JADX WARN: Code duplicated, block: B:117:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:119:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:120:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:123:0x01d0  */
    /* JADX WARN: Code duplicated, block: B:125:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:128:0x01d9  */
    /* JADX WARN: Code duplicated, block: B:129:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:131:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:133:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:134:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:137:0x01f7  */
    /* JADX WARN: Code duplicated, block: B:139:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:185:0x028f  */
    /* JADX WARN: Code duplicated, block: B:57:0x0100  */
    /* JADX WARN: Code duplicated, block: B:59:0x010a  */
    /* JADX WARN: Code duplicated, block: B:63:0x0117 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x0119  */
    /* JADX WARN: Code duplicated, block: B:65:0x0121  */
    /* JADX WARN: Code duplicated, block: B:67:0x0124  */
    /* JADX WARN: Code duplicated, block: B:72:0x0133 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x0135  */
    /* JADX WARN: Code duplicated, block: B:74:0x013d  */
    /* JADX WARN: Code duplicated, block: B:76:0x0140  */
    /* JADX WARN: Code duplicated, block: B:79:0x0146  */
    /* JADX WARN: Code duplicated, block: B:80:0x0150  */
    /* JADX WARN: Code duplicated, block: B:83:0x0156  */
    /* JADX WARN: Code duplicated, block: B:84:0x015b  */
    /* JADX WARN: Code duplicated, block: B:89:0x0167 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:90:0x0169  */
    /* JADX WARN: Code duplicated, block: B:91:0x0171  */
    /* JADX WARN: Code duplicated, block: B:93:0x0174  */
    /* JADX WARN: Code duplicated, block: B:98:0x0183 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:99:0x0185  */
    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        String string;
        String string2;
        String string3;
        long j;
        int i;
        String string4;
        String string5;
        String string6;
        Integer numValueOf;
        Integer numValueOf2;
        boolean z;
        boolean z2;
        String strNormalizeHomeUrlIfNeeded;
        String string7;
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        initViews(view);
        setupWindowInsetsAndNotch(view);
        setupListeners();
        setupBackPressHandler();
        boolean z3 = true;
        updateTopBarLayoutForOrientation(getResources().getConfiguration().orientation == 2);
        updateTabCounterBadge();
        GhostGeckoRuntimeManager ghostGeckoRuntimeManager = GhostGeckoRuntimeManager.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        ghostGeckoRuntimeManager.withExtensionReady(contextRequireContext, new Function2() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda60
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return WebBrowserFragment.onViewCreated$lambda$0(this.f$0, (GeckoRuntime) obj, (WebExtension) obj2);
            }
        });
        GhostGeckoRuntimeManager.INSTANCE.registerListener(this.extensionListener);
        GhostGeckoRuntimeManager ghostGeckoRuntimeManager2 = GhostGeckoRuntimeManager.INSTANCE;
        BrowserAdBlockManager browserAdBlockManager = this.adBlockManager;
        EditText editText = null;
        if (browserAdBlockManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
            browserAdBlockManager = null;
        }
        ghostGeckoRuntimeManager2.updateAdBlockLevel(browserAdBlockManager.getCurrentLevel().getPrefValue());
        Bundle arguments = getArguments();
        boolean z4 = arguments != null ? arguments.getBoolean(ARG_AUTO_DISPATCH, false) : false;
        this.isAutoDispatchMode = z4;
        if (z4 && this.autoDispatchExtractorAcquired.compareAndSet(false, true)) {
            GhostGeckoRuntimeManager.INSTANCE.setAggressiveExtractorMode(true);
        }
        this.bypassNativeResolvers = arguments != null ? arguments.getBoolean(ARG_BYPASS_NATIVE_RESOLVERS, false) : false;
        if (arguments == null || (string = arguments.getString(ARG_BROWSER_ORIGIN)) == null) {
            string = this.isAutoDispatchMode ? "origin_vod" : "origin_web";
        }
        this.browserOrigin = string;
        if (this.isAutoDispatchMode || Intrinsics.areEqual(string, "origin_vod") || (arguments != null && arguments.containsKey(ARG_VOD_STREAM_ID))) {
            if (!Intrinsics.areEqual(this.browserOrigin, "origin_live")) {
                this.browserOrigin = "origin_vod";
            }
            if (arguments != null || (string2 = arguments.getString(ARG_VOD_TITLE)) == null) {
                if (arguments != null) {
                    string2 = arguments.getString(ARG_SILENT_TITLE);
                } else {
                    string2 = null;
                }
                if (string2 == null) {
                    string2 = this.autoDispatchMovieTitle;
                }
            }
            this.autoDispatchMovieTitle = string2;
            if (arguments != null || (string3 = arguments.getString(ARG_VOD_POSTER)) == null) {
                if (arguments != null) {
                    string3 = arguments.getString(ARG_SILENT_POSTER);
                } else {
                    string3 = null;
                }
                if (string3 == null) {
                    string3 = this.autoDispatchPosterUrl;
                }
            }
            this.autoDispatchPosterUrl = string3;
            if (arguments != null) {
                j = arguments.getLong(ARG_VOD_START_POS, 0L);
            } else {
                j = this.autoDispatchStartPositionMs;
            }
            this.autoDispatchStartPositionMs = j;
            if (arguments != null) {
                i = arguments.getInt(ARG_VOD_SOURCE_ID, -1);
            } else {
                i = this.autoDispatchVodSourceId;
            }
            this.autoDispatchVodSourceId = i;
            if (arguments != null || (string4 = arguments.getString(ARG_VOD_STREAM_ID)) == null) {
                if (arguments != null) {
                    string4 = arguments.getString(ARG_SILENT_STREAM_ID);
                } else {
                    string4 = null;
                }
                if (string4 == null) {
                    string4 = this.autoDispatchVodStreamId;
                }
            }
            this.autoDispatchVodStreamId = string4;
            if (arguments != null || (string5 = arguments.getString(ARG_VOD_TMDB_ID)) == null) {
                if (arguments != null) {
                    string5 = arguments.getString(ARG_SILENT_TMDB_ID);
                } else {
                    string5 = null;
                }
                if (string5 == null) {
                    string5 = this.autoDispatchTmdbId;
                }
            }
            this.autoDispatchTmdbId = string5;
            if (arguments != null || (string6 = arguments.getString(ARG_VOD_IMDB_ID)) == null) {
                if (arguments != null) {
                    string6 = arguments.getString(ARG_SILENT_IMDB_ID);
                } else {
                    string6 = null;
                }
                if (string6 == null) {
                    string6 = this.autoDispatchImdbId;
                }
            }
            this.autoDispatchImdbId = string6;
            if (arguments != null) {
                numValueOf = Integer.valueOf(arguments.getInt(ARG_VOD_SEASON, -1));
            } else {
                numValueOf = null;
            }
            if (numValueOf == null) {
                numValueOf = this.autoDispatchSeason;
            } else {
                if (numValueOf.intValue() != -1) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (!z2) {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    numValueOf = this.autoDispatchSeason;
                }
            }
            this.autoDispatchSeason = numValueOf;
            if (arguments != null) {
                numValueOf2 = Integer.valueOf(arguments.getInt(ARG_VOD_EPISODE, -1));
            } else {
                numValueOf2 = null;
            }
            if (numValueOf2 == null) {
                numValueOf2 = this.autoDispatchEpisode;
            } else {
                if (numValueOf2.intValue() != -1) {
                    z = true;
                } else {
                    z = false;
                }
                if (!z) {
                    numValueOf2 = null;
                }
                if (numValueOf2 == null) {
                    numValueOf2 = this.autoDispatchEpisode;
                }
            }
            this.autoDispatchEpisode = numValueOf2;
        } else {
            if ((arguments != null ? arguments.getInt(ARG_VOD_SOURCE_ID, -1) : -1) != -1) {
                if (!Intrinsics.areEqual(this.browserOrigin, "origin_live")) {
                    this.browserOrigin = "origin_vod";
                }
                if (arguments != null) {
                    if (arguments != null) {
                        string2 = arguments.getString(ARG_SILENT_TITLE);
                    } else {
                        string2 = null;
                    }
                    if (string2 == null) {
                        string2 = this.autoDispatchMovieTitle;
                    }
                } else {
                    if (arguments != null) {
                        string2 = arguments.getString(ARG_SILENT_TITLE);
                    } else {
                        string2 = null;
                    }
                    if (string2 == null) {
                        string2 = this.autoDispatchMovieTitle;
                    }
                }
                this.autoDispatchMovieTitle = string2;
                if (arguments != null) {
                    if (arguments != null) {
                        string3 = arguments.getString(ARG_SILENT_POSTER);
                    } else {
                        string3 = null;
                    }
                    if (string3 == null) {
                        string3 = this.autoDispatchPosterUrl;
                    }
                } else {
                    if (arguments != null) {
                        string3 = arguments.getString(ARG_SILENT_POSTER);
                    } else {
                        string3 = null;
                    }
                    if (string3 == null) {
                        string3 = this.autoDispatchPosterUrl;
                    }
                }
                this.autoDispatchPosterUrl = string3;
                if (arguments != null) {
                    j = arguments.getLong(ARG_VOD_START_POS, 0L);
                } else {
                    j = this.autoDispatchStartPositionMs;
                }
                this.autoDispatchStartPositionMs = j;
                if (arguments != null) {
                    i = arguments.getInt(ARG_VOD_SOURCE_ID, -1);
                } else {
                    i = this.autoDispatchVodSourceId;
                }
                this.autoDispatchVodSourceId = i;
                if (arguments != null) {
                    if (arguments != null) {
                        string4 = arguments.getString(ARG_SILENT_STREAM_ID);
                    } else {
                        string4 = null;
                    }
                    if (string4 == null) {
                        string4 = this.autoDispatchVodStreamId;
                    }
                } else {
                    if (arguments != null) {
                        string4 = arguments.getString(ARG_SILENT_STREAM_ID);
                    } else {
                        string4 = null;
                    }
                    if (string4 == null) {
                        string4 = this.autoDispatchVodStreamId;
                    }
                }
                this.autoDispatchVodStreamId = string4;
                if (arguments != null) {
                    if (arguments != null) {
                        string5 = arguments.getString(ARG_SILENT_TMDB_ID);
                    } else {
                        string5 = null;
                    }
                    if (string5 == null) {
                        string5 = this.autoDispatchTmdbId;
                    }
                } else {
                    if (arguments != null) {
                        string5 = arguments.getString(ARG_SILENT_TMDB_ID);
                    } else {
                        string5 = null;
                    }
                    if (string5 == null) {
                        string5 = this.autoDispatchTmdbId;
                    }
                }
                this.autoDispatchTmdbId = string5;
                if (arguments != null) {
                    if (arguments != null) {
                        string6 = arguments.getString(ARG_SILENT_IMDB_ID);
                    } else {
                        string6 = null;
                    }
                    if (string6 == null) {
                        string6 = this.autoDispatchImdbId;
                    }
                } else {
                    if (arguments != null) {
                        string6 = arguments.getString(ARG_SILENT_IMDB_ID);
                    } else {
                        string6 = null;
                    }
                    if (string6 == null) {
                        string6 = this.autoDispatchImdbId;
                    }
                }
                this.autoDispatchImdbId = string6;
                if (arguments != null) {
                    numValueOf = Integer.valueOf(arguments.getInt(ARG_VOD_SEASON, -1));
                } else {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    numValueOf = this.autoDispatchSeason;
                } else {
                    if (numValueOf.intValue() != -1) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (!z2) {
                        numValueOf = null;
                    }
                    if (numValueOf == null) {
                        numValueOf = this.autoDispatchSeason;
                    }
                }
                this.autoDispatchSeason = numValueOf;
                if (arguments != null) {
                    numValueOf2 = Integer.valueOf(arguments.getInt(ARG_VOD_EPISODE, -1));
                } else {
                    numValueOf2 = null;
                }
                if (numValueOf2 == null) {
                    numValueOf2 = this.autoDispatchEpisode;
                } else {
                    if (numValueOf2.intValue() != -1) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (!z) {
                        numValueOf2 = null;
                    }
                    if (numValueOf2 == null) {
                        numValueOf2 = this.autoDispatchEpisode;
                    }
                }
                this.autoDispatchEpisode = numValueOf2;
            } else {
                Context context = getContext();
                Object systemService = context != null ? context.getSystemService("uimode") : null;
                UiModeManager uiModeManager = systemService instanceof UiModeManager ? (UiModeManager) systemService : null;
                if (uiModeManager != null && uiModeManager.getCurrentModeType() == 4) {
                    Toast.makeText(requireContext(), getString(R.string.ui_browser_tv_remote_hint), 1).show();
                }
            }
        }
        Bundle arguments2 = getArguments();
        boolean z5 = arguments2 != null ? arguments2.getBoolean("force_reload") : false;
        Bundle arguments3 = getArguments();
        String string8 = arguments3 != null ? arguments3.getString("target_url") : null;
        String str = (arguments == null || (string7 = arguments.getString(ARG_INITIAL_REFERER)) == null || !StringsKt.startsWith(string7, ProxyConfig.MATCH_HTTP, true)) ? null : string7;
        String str2 = string8;
        boolean z6 = str2 == null || StringsKt.isBlank(str2);
        if (!z6) {
            Companion companion = INSTANCE;
            Intrinsics.checkNotNull(string8);
            strNormalizeHomeUrlIfNeeded = companion.normalizeHomeUrlIfNeeded(string8);
        } else if (z5) {
            strNormalizeHomeUrlIfNeeded = DEFAULT_HOME_URL;
        } else {
            String str3 = lastVisitedUrl;
            if ((str3 == null || StringsKt.isBlank(str3)) || this.isIncognitoMode) {
                strNormalizeHomeUrlIfNeeded = DEFAULT_HOME_URL;
            } else {
                String strNormalizeHomeUrlIfNeeded2 = INSTANCE.normalizeHomeUrlIfNeeded(lastVisitedUrl);
                String str4 = strNormalizeHomeUrlIfNeeded2;
                if (StringsKt.isBlank(str4) || (StringsKt.contains$default((CharSequence) str4, (CharSequence) "google.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str4, (CharSequence) "/search", false, 2, (Object) null))) {
                    strNormalizeHomeUrlIfNeeded = DEFAULT_HOME_URL;
                } else {
                    strNormalizeHomeUrlIfNeeded = strNormalizeHomeUrlIfNeeded2;
                }
            }
        }
        BrowserTab browserTabCreateNewTab$default = createNewTab$default(this, strNormalizeHomeUrlIfNeeded, true, false, str, 4, null);
        if (z6 && !z5) {
            String str5 = lastVisitedUrl;
            if (str5 != null && !StringsKt.isBlank(str5)) {
                z3 = false;
            }
            if (!z3 && !this.isIncognitoMode) {
                browserTabCreateNewTab$default.getSniffedVideos().clear();
                browserTabCreateNewTab$default.getSniffedVideos().addAll(savedSniffedVideos);
                browserTabCreateNewTab$default.getSniffedSubtitles().clear();
                browserTabCreateNewTab$default.getSniffedSubtitles().addAll(savedSniffedSubtitles);
                updatePlayButtonState();
                String str6 = lastVisitedUrl;
                if (str6 != null) {
                    if (INSTANCE.isHomePage(str6)) {
                        EditText editText2 = this.etUrl;
                        if (editText2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                            editText2 = null;
                        }
                        editText2.setText("");
                        updateBookmarkIcon(null);
                    } else {
                        EditText editText3 = this.etUrl;
                        if (editText3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                        } else {
                            editText = editText3;
                        }
                        editText.setText(getDisplayUrl(str6));
                        updateBookmarkIcon(str6);
                    }
                }
            }
        }
        if (this.isAutoDispatchMode) {
            return;
        }
        observeBrowserDownloads();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onViewCreated$lambda$0(WebBrowserFragment webBrowserFragment, GeckoRuntime geckoRuntime, WebExtension webExtension) {
        Intrinsics.checkNotNullParameter(geckoRuntime, "<unused var>");
        GhostGeckoRuntimeManager.INSTANCE.attachSessionExtensionDelegate(webExtension);
        GhostGeckoRuntimeManager ghostGeckoRuntimeManager = GhostGeckoRuntimeManager.INSTANCE;
        BrowserAdBlockManager browserAdBlockManager = webBrowserFragment.adBlockManager;
        if (browserAdBlockManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
            browserAdBlockManager = null;
        }
        ghostGeckoRuntimeManager.updateAdBlockLevel(browserAdBlockManager.getCurrentLevel().getPrefValue());
        return Unit.INSTANCE;
    }

    private final void initViews(View root) {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        this.bookmarkManager = new BrowserBookmarkManager(contextRequireContext);
        Context contextRequireContext2 = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        this.historyManager = new BrowserHistoryManager(contextRequireContext2);
        Context contextRequireContext3 = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext3, "requireContext(...)");
        this.shortcutsManager = new BrowserShortcutsManager(contextRequireContext3);
        Context contextRequireContext4 = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext4, "requireContext(...)");
        this.adBlockManager = new BrowserAdBlockManager(contextRequireContext4);
        View viewFindViewById = root.findViewById(R.id.browser_top_bar);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.topBarLayout = viewFindViewById;
        View viewFindViewById2 = root.findViewById(R.id.browser_webview_container);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.layoutWebViewContainer = (FrameLayout) viewFindViewById2;
        View viewFindViewById3 = root.findViewById(R.id.et_browser_url);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.etUrl = (EditText) viewFindViewById3;
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Context contextRequireContext5 = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext5, "requireContext(...)");
        View view = null;
        if (companion.isTvDevice(contextRequireContext5)) {
            EditText editText = this.etUrl;
            if (editText == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText = null;
            }
            editText.setShowSoftInputOnFocus(false);
            EditText editText2 = this.etUrl;
            if (editText2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText2 = null;
            }
            editText2.setCursorVisible(false);
        } else {
            EditText editText3 = this.etUrl;
            if (editText3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText3 = null;
            }
            editText3.setShowSoftInputOnFocus(true);
            EditText editText4 = this.etUrl;
            if (editText4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText4 = null;
            }
            editText4.setCursorVisible(true);
        }
        this.isUrlEditModeActive = false;
        View viewFindViewById4 = root.findViewById(R.id.btn_clear_url);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.btnClearUrl = (ImageButton) viewFindViewById4;
        View viewFindViewById5 = root.findViewById(R.id.btn_browser_go);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.btnGo = (ImageButton) viewFindViewById5;
        View viewFindViewById6 = root.findViewById(R.id.btn_browser_back);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        this.btnBack = (ImageButton) viewFindViewById6;
        View viewFindViewById7 = root.findViewById(R.id.btn_browser_forward);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
        this.btnForward = (ImageButton) viewFindViewById7;
        View viewFindViewById8 = root.findViewById(R.id.btn_browser_refresh);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById8, "findViewById(...)");
        this.btnRefresh = (ImageButton) viewFindViewById8;
        View viewFindViewById9 = root.findViewById(R.id.btn_browser_home);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById9, "findViewById(...)");
        this.btnHome = (ImageButton) viewFindViewById9;
        View viewFindViewById10 = root.findViewById(R.id.btn_browser_bookmark);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById10, "findViewById(...)");
        this.btnBookmark = (ImageButton) viewFindViewById10;
        View viewFindViewById11 = root.findViewById(R.id.btn_browser_bookmarks_list);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById11, "findViewById(...)");
        this.btnBookmarksList = (ImageButton) viewFindViewById11;
        View viewFindViewById12 = root.findViewById(R.id.btn_browser_history);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById12, "findViewById(...)");
        this.btnHistory = (ImageButton) viewFindViewById12;
        View viewFindViewById13 = root.findViewById(R.id.btn_browser_desktop_toggle);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById13, "findViewById(...)");
        this.btnDesktopToggle = (ImageButton) viewFindViewById13;
        TextView textView = (TextView) root.findViewById(R.id.btn_browser_zoom);
        this.btnBrowserZoom = textView;
        if (textView != null) {
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = GhostGeckoRuntimeManager.INSTANCE;
            Context contextRequireContext6 = requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext6, "requireContext(...)");
            textView.setText(getString(R.string.ui_browser_zoom_percent_format, Integer.valueOf(ghostGeckoRuntimeManager.getSavedZoomPercent(contextRequireContext6))));
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda76
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.showZoomLevelDialog();
                }
            });
        }
        View viewFindViewById14 = root.findViewById(R.id.btn_browser_fullscreen);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById14, "findViewById(...)");
        this.btnBrowserFullscreen = (ImageButton) viewFindViewById14;
        View viewFindViewById15 = root.findViewById(R.id.btn_exit_fullscreen);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById15, "findViewById(...)");
        this.btnExitFullscreen = (ImageButton) viewFindViewById15;
        View viewFindViewById16 = root.findViewById(R.id.btn_browser_adblock);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById16, "findViewById(...)");
        this.btnAdBlock = (ImageButton) viewFindViewById16;
        View viewFindViewById17 = root.findViewById(R.id.btn_browser_incognito);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById17, "findViewById(...)");
        this.btnIncognito = (ImageButton) viewFindViewById17;
        View viewFindViewById18 = root.findViewById(R.id.tv_incognito_badge);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById18, "findViewById(...)");
        this.tvIncognitoBadge = (TextView) viewFindViewById18;
        View viewFindViewById19 = root.findViewById(R.id.layout_shortcut_chips);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById19, "findViewById(...)");
        this.layoutShortcutChips = (LinearLayout) viewFindViewById19;
        View viewFindViewById20 = root.findViewById(R.id.btn_add_shortcut_chip);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById20, "findViewById(...)");
        this.btnAddShortcutChip = (Button) viewFindViewById20;
        View viewFindViewById21 = root.findViewById(R.id.browser_progress_bar);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById21, "findViewById(...)");
        this.progressBar = (ProgressBar) viewFindViewById21;
        View viewFindViewById22 = root.findViewById(R.id.layout_tab_bar_row);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById22, "findViewById(...)");
        this.layoutTabBarRow = viewFindViewById22;
        View viewFindViewById23 = root.findViewById(R.id.scroll_browser_tabs);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById23, "findViewById(...)");
        this.scrollBrowserTabs = (HorizontalScrollView) viewFindViewById23;
        View viewFindViewById24 = root.findViewById(R.id.layout_browser_tabs);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById24, "findViewById(...)");
        this.layoutBrowserTabs = (LinearLayout) viewFindViewById24;
        View viewFindViewById25 = root.findViewById(R.id.btn_add_browser_tab);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById25, "findViewById(...)");
        this.btnAddBrowserTab = (ImageButton) viewFindViewById25;
        this.layoutBtnBrowserTabs = root.findViewById(R.id.layout_btn_browser_tabs);
        this.tvBrowserTabCount = (TextView) root.findViewById(R.id.tv_browser_tab_count);
        View view2 = this.layoutBtnBrowserTabs;
        if (view2 != null) {
            view2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda77
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    this.f$0.showTabSwitcherDialog();
                }
            });
        }
        View view3 = this.layoutBtnBrowserTabs;
        if (view3 != null) {
            view3.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda78
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view4) {
                    return WebBrowserFragment.initViews$lambda$2(this.f$0, view4);
                }
            });
        }
        this.layoutTopBarSingleRow = root.findViewById(R.id.layout_top_bar_single_row);
        this.layoutTopBarPortraitRow = root.findViewById(R.id.layout_top_bar_portrait_row);
        this.slotUrlBarLandscape = (FrameLayout) root.findViewById(R.id.slot_url_bar_landscape);
        this.slotUrlBarPortrait = (FrameLayout) root.findViewById(R.id.slot_url_bar_portrait);
        this.layoutNavButtons = root.findViewById(R.id.layout_nav_buttons);
        this.layoutActionButtons = root.findViewById(R.id.layout_action_buttons);
        this.layoutPortraitButtonsHost = (LinearLayout) root.findViewById(R.id.layout_portrait_buttons_host);
        this.layoutUrlBarContainer = root.findViewById(R.id.layout_url_bar_container);
        View viewFindViewById26 = root.findViewById(R.id.btn_browser_mouse);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById26, "findViewById(...)");
        this.btnBrowserMouse = viewFindViewById26;
        View viewFindViewById27 = root.findViewById(R.id.btn_browser_quick_actions);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById27, "findViewById(...)");
        this.btnQuickActions = viewFindViewById27;
        if (viewFindViewById27 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuickActions");
        } else {
            view = viewFindViewById27;
        }
        view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda79
            @Override // android.view.View.OnClickListener
            public final void onClick(View view4) {
                this.f$0.showQuickActionDialog();
            }
        });
        View viewFindViewById28 = root.findViewById(R.id.layout_mouse_overlay);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById28, "findViewById(...)");
        this.layoutMouseOverlay = (FrameLayout) viewFindViewById28;
        View viewFindViewById29 = root.findViewById(R.id.iv_mouse_cursor);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById29, "findViewById(...)");
        this.ivMouseCursor = (ImageView) viewFindViewById29;
        View viewFindViewById30 = root.findViewById(R.id.layout_mouse_hud);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById30, "findViewById(...)");
        this.layoutMouseHud = viewFindViewById30;
        updateAdBlockIcon();
        View viewFindViewById31 = root.findViewById(R.id.btn_play_in_player);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById31, "findViewById(...)");
        this.btnPlayInPlayer = viewFindViewById31;
        View viewFindViewById32 = root.findViewById(R.id.layout_play_in_fab);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById32, "findViewById(...)");
        this.layoutPlayInFab = viewFindViewById32;
        View viewFindViewById33 = root.findViewById(R.id.divider_fab_download);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById33, "findViewById(...)");
        this.dividerFabDownload = viewFindViewById33;
        View viewFindViewById34 = root.findViewById(R.id.btn_download_in_fab);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById34, "findViewById(...)");
        this.btnDownloadInFab = (ImageView) viewFindViewById34;
        View viewFindViewById35 = root.findViewById(R.id.iv_play_icon);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById35, "findViewById(...)");
        this.ivPlayIcon = (ImageView) viewFindViewById35;
        View viewFindViewById36 = root.findViewById(R.id.tv_play_button_text);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById36, "findViewById(...)");
        this.tvPlayButtonText = (TextView) viewFindViewById36;
        View viewFindViewById37 = root.findViewById(R.id.tv_detected_badge);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById37, "findViewById(...)");
        this.tvDetectedBadge = (TextView) viewFindViewById37;
        View viewFindViewById38 = root.findViewById(R.id.layout_browser_download_strip);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById38, "findViewById(...)");
        this.layoutBrowserDownloadStrip = viewFindViewById38;
        View viewFindViewById39 = root.findViewById(R.id.layout_browser_download_info);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById39, "findViewById(...)");
        this.layoutBrowserDownloadInfo = viewFindViewById39;
        View viewFindViewById40 = root.findViewById(R.id.iv_browser_download_icon);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById40, "findViewById(...)");
        this.ivBrowserDownloadIcon = (ImageView) viewFindViewById40;
        View viewFindViewById41 = root.findViewById(R.id.tv_browser_download_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById41, "findViewById(...)");
        this.tvBrowserDownloadTitle = (TextView) viewFindViewById41;
        View viewFindViewById42 = root.findViewById(R.id.tv_browser_download_stats);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById42, "findViewById(...)");
        this.tvBrowserDownloadStats = (TextView) viewFindViewById42;
        View viewFindViewById43 = root.findViewById(R.id.btn_browser_download_action);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById43, "findViewById(...)");
        this.btnBrowserDownloadAction = (TextView) viewFindViewById43;
        View viewFindViewById44 = root.findViewById(R.id.btn_browser_download_cancel);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById44, "findViewById(...)");
        this.btnBrowserDownloadCancel = (ImageButton) viewFindViewById44;
        View viewFindViewById45 = root.findViewById(R.id.pb_browser_download);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById45, "findViewById(...)");
        this.pbBrowserDownload = (ProgressBar) viewFindViewById45;
        View viewFindViewById46 = root.findViewById(R.id.layout_extracting_overlay);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById46, "findViewById(...)");
        this.layoutExtractingOverlay = (FrameLayout) viewFindViewById46;
        View viewFindViewById47 = root.findViewById(R.id.tv_extracting_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById47, "findViewById(...)");
        this.tvExtractingTitle = (TextView) viewFindViewById47;
        View viewFindViewById48 = root.findViewById(R.id.tv_extracting_subtitle);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById48, "findViewById(...)");
        this.tvExtractingSubtitle = (TextView) viewFindViewById48;
        View viewFindViewById49 = root.findViewById(R.id.btn_cancel_extract);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById49, "findViewById(...)");
        this.btnCancelExtract = (Button) viewFindViewById49;
        renderShortcutChips();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initViews$lambda$2(WebBrowserFragment webBrowserFragment, View view) {
        createNewTab$default(webBrowserFragment, DEFAULT_HOME_URL, true, false, null, 12, null);
        EditText editText = webBrowserFragment.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        editText.requestFocus();
        return true;
    }

    static /* synthetic */ BrowserTab createNewTab$default(WebBrowserFragment webBrowserFragment, String str, boolean z, boolean z2, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            str = DEFAULT_HOME_URL;
        }
        if ((i & 2) != 0) {
            z = true;
        }
        if ((i & 4) != 0) {
            z2 = true;
        }
        if ((i & 8) != 0) {
            str2 = null;
        }
        return webBrowserFragment.createNewTab(str, z, z2, str2);
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:63:0x0124  */
    /* JADX WARN: Code duplicated, block: B:89:0x01b2  */
    private final BrowserTab createNewTab(String url, boolean selectNewTab, boolean isDesktop, String initialReferer) throws Throwable {
        boolean z;
        boolean z2;
        boolean z3;
        GeckoSession session;
        boolean z4;
        boolean z5;
        Integer next;
        Context context = getContext();
        if (context != null && MainActivity.INSTANCE.isTvDevice(context) && this.tabs.size() >= 2) {
            Iterator<Integer> it = CollectionsKt.getIndices(this.tabs).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (next.intValue() == this.activeTabIndex);
            Integer num = next;
            closeTab(num != null ? num.intValue() : 0);
        }
        Companion companion = INSTANCE;
        String strNormalizeHomeUrlIfNeeded = companion.normalizeHomeUrlIfNeeded(url);
        boolean z6 = companion.isHomePage(strNormalizeHomeUrlIfNeeded) && !Intrinsics.areEqual(strNormalizeHomeUrlIfNeeded, "about:blank");
        String localizedHomeUrl = z6 ? getLocalizedHomeUrl() : null;
        GhostGeckoRuntimeManager.PrewarmedHomeSession prewarmedHomeSessionConsumePrewarmedHomeSession = (this.isIncognitoMode || this.isAutoDispatchMode || !isDesktop) ? null : GhostGeckoRuntimeManager.INSTANCE.consumePrewarmedHomeSession();
        if (prewarmedHomeSessionConsumePrewarmedHomeSession != null) {
            session = prewarmedHomeSessionConsumePrewarmedHomeSession.getSession();
            GeckoSessionSettings settings = session.getSettings();
            if (this.isAutoDispatchMode) {
                z5 = false;
            } else {
                BrowserAdBlockManager browserAdBlockManager = this.adBlockManager;
                if (browserAdBlockManager == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
                    browserAdBlockManager = null;
                }
                if (browserAdBlockManager.isNetworkAdBlockingEnabled()) {
                    z5 = true;
                } else {
                    z5 = false;
                }
            }
            settings.setUseTrackingProtection(z5);
            boolean z7 = z6 && localizedHomeUrl != null && StringsKt.equals(prewarmedHomeSessionConsumePrewarmedHomeSession.getLoadedUrl(), localizedHomeUrl, true);
            Log.d(this.TAG, "⚡ Önceden ısıtılmış Gecko oturumu kullanıldı (homeHit=" + z7 + ", loaded=" + prewarmedHomeSessionConsumePrewarmedHomeSession.isLoaded() + ")");
            z3 = z7;
            z2 = false;
        } else {
            GeckoSessionSettings geckoSessionSettingsBuild = new GeckoSessionSettings.Builder().usePrivateMode(this.isIncognitoMode).userAgentMode(isDesktop ? 1 : 0).viewportMode(isDesktop ? 1 : 0).build();
            Intrinsics.checkNotNullExpressionValue(geckoSessionSettingsBuild, "build(...)");
            GeckoSession geckoSession = new GeckoSession(geckoSessionSettingsBuild);
            GeckoSessionSettings settings2 = geckoSession.getSettings();
            if (this.isAutoDispatchMode) {
                z = false;
            } else {
                BrowserAdBlockManager browserAdBlockManager2 = this.adBlockManager;
                if (browserAdBlockManager2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
                    browserAdBlockManager2 = null;
                }
                if (browserAdBlockManager2.isNetworkAdBlockingEnabled()) {
                    z = true;
                } else {
                    z = false;
                }
            }
            settings2.setUseTrackingProtection(z);
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = GhostGeckoRuntimeManager.INSTANCE;
            Context contextRequireContext = requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            GeckoRuntime orCreateRuntime = ghostGeckoRuntimeManager.getOrCreateRuntime(contextRequireContext);
            if (orCreateRuntime != null) {
                geckoSession.open(orCreateRuntime);
            }
            z2 = false;
            z3 = false;
            session = geckoSession;
        }
        GeckoView geckoView = new GeckoView(requireContext());
        geckoView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        geckoView.setBackgroundColor(Color.parseColor("#0B0E14"));
        geckoView.setFocusable(true);
        geckoView.setFocusableInTouchMode(true);
        geckoView.setVisibility(8);
        geckoView.setSession(session);
        if (!z3 || localizedHomeUrl == null) {
            localizedHomeUrl = strNormalizeHomeUrlIfNeeded;
        }
        String string = UUID.randomUUID().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String string2 = (companion.isHomePage(strNormalizeHomeUrlIfNeeded) || StringsKt.isBlank(strNormalizeHomeUrlIfNeeded) || Intrinsics.areEqual(strNormalizeHomeUrlIfNeeded, "about:blank")) ? getString(R.string.ui_ana_sayfa) : strNormalizeHomeUrlIfNeeded;
        Intrinsics.checkNotNull(string2);
        if (z3) {
            if (prewarmedHomeSessionConsumePrewarmedHomeSession != null ? prewarmedHomeSessionConsumePrewarmedHomeSession.isLoaded() : z2) {
                z4 = z2;
            } else {
                z4 = true;
            }
        } else {
            z4 = z2;
        }
        GeckoSession geckoSession2 = session;
        final BrowserTab browserTab = new BrowserTab(string, geckoView, geckoSession2, localizedHomeUrl, string2, false, false, 0, null, null, null, null, null, isDesktop, false, null, null, 0, z4, false, z6, null, 0, 0L, null, null, null, false, null, 535551968, null);
        configureGeckoSession(geckoSession2, browserTab);
        FrameLayout frameLayout = this.layoutWebViewContainer;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutWebViewContainer");
            frameLayout = null;
        }
        frameLayout.addView(geckoView);
        this.tabs.add(browserTab);
        int size = this.tabs.size() - 1;
        if (selectNewTab) {
            switchToTab(size);
        } else {
            renderTabs();
        }
        if (z3) {
            if (selectNewTab) {
                if (!(prewarmedHomeSessionConsumePrewarmedHomeSession != null ? prewarmedHomeSessionConsumePrewarmedHomeSession.isLoaded() : false)) {
                    ProgressBar progressBar = this.progressBar;
                    if (progressBar == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                        progressBar = null;
                    }
                    progressBar.setVisibility(0);
                    ProgressBar progressBar2 = this.progressBar;
                    if (progressBar2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                        progressBar2 = null;
                    }
                    progressBar2.setProgress(35);
                }
            }
            geckoView.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.createNewTab$lambda$5(this.f$0, browserTab);
                }
            });
            return browserTab;
        }
        if (!StringsKt.isBlank(strNormalizeHomeUrlIfNeeded) && !Intrinsics.areEqual(strNormalizeHomeUrlIfNeeded, "about:blank")) {
            if (selectNewTab && z6) {
                ProgressBar progressBar3 = this.progressBar;
                if (progressBar3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                    progressBar3 = null;
                }
                progressBar3.setVisibility(0);
                ProgressBar progressBar4 = this.progressBar;
                if (progressBar4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                    progressBar4 = null;
                }
                progressBar4.setProgress(20);
            }
            loadUrlInTab(browserTab, strNormalizeHomeUrlIfNeeded, initialReferer);
        }
        return browserTab;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createNewTab$lambda$5(WebBrowserFragment webBrowserFragment, BrowserTab browserTab) {
        if (webBrowserFragment.isAdded() && Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab()) && INSTANCE.isHomePage(browserTab.getUrl())) {
            webBrowserFragment.scrollGeckoBy(browserTab, 0, -20000);
        }
    }

    private final boolean isTabPageInteractive(BrowserTab tab) {
        if (tab == null || tab.getNeedsProcessRecovery() || !tab.getSession().isOpen() || tab.getHasLoadError() || StringsKt.isBlank(tab.getUrl()) || Intrinsics.areEqual(tab.getUrl(), "about:blank")) {
            return false;
        }
        return INSTANCE.isHomePage(tab.getUrl()) || tab.isPageNavReady() || !tab.isPageLoading();
    }

    private final boolean isViewDescendantOf(View child, View ancestor) {
        if (child != null && ancestor != null) {
            while (child != null) {
                if (child == ancestor) {
                    return true;
                }
                Object parent = child.getParent();
                child = parent instanceof View ? (View) parent : null;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleTabProcessTermination(final BrowserTab tab, final String reason) {
        tab.setNeedsProcessRecovery(true);
        tab.setPageNavReady(false);
        tab.setPageLoading(false);
        tab.setHasLoadError(true);
        FragmentActivity activity = getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    WebBrowserFragment.handleTabProcessTermination$lambda$0(this.f$0, tab, reason);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleTabProcessTermination$lambda$0(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, String str) throws Throwable {
        if (webBrowserFragment.isAdded()) {
            if (!webBrowserFragment.isHidden() && webBrowserFragment.isResumed() && Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                Log.i(webBrowserFragment.TAG, "🔄 [GeckoBrowser] Görünür sekme için süreç kurtarma başlatılıyor (" + str + "): " + browserTab.getUrl());
                webBrowserFragment.recoverTabSession(browserTab);
                return;
            }
            if (webBrowserFragment.isHidden() || !Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                return;
            }
            webBrowserFragment.focusTopBarSafe();
        }
    }

    private final void recoverTabSession(BrowserTab tab) throws Throwable {
        GeckoRuntime orCreateRuntime;
        Object objM11376constructorimpl;
        Context context = getContext();
        if (context == null || !isAdded() || (orCreateRuntime = GhostGeckoRuntimeManager.INSTANCE.getOrCreateRuntime(context)) == null) {
            return;
        }
        if (!tab.getSession().isOpen()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment = this;
                tab.getSession().open(orCreateRuntime);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment2 = this;
            tab.getGeckoView().releaseSession();
            tab.getGeckoView().setSession(tab.getSession());
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        tab.getGeckoView().setVisibility(0);
        tab.getSession().setActive(true);
        tab.getSession().setFocused(true);
        tab.setNeedsProcessRecovery(false);
        tab.setHasLoadError(false);
        tab.setPageLoading(true);
        tab.setPageNavReady(false);
        GeckoSession.SessionState savedSessionState = tab.getSavedSessionState();
        String url = tab.getUrl();
        if (savedSessionState != null) {
            try {
                Result.Companion companion5 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment3 = this;
                tab.getSession().restoreState(savedSessionState);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th3) {
                Result.Companion companion6 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
                if (!StringsKt.isBlank(url) && !Intrinsics.areEqual(url, "about:blank")) {
                    tab.getSession().loadUri(url);
                } else {
                    tab.getSession().reload();
                }
            }
            Result.m11375boximpl(objM11376constructorimpl);
        } else if (!StringsKt.isBlank(url) && !Intrinsics.areEqual(url, "about:blank")) {
            tab.getSession().loadUri(url);
        } else {
            tab.getSession().reload();
        }
        if (!Intrinsics.areEqual(tab, getCurrentTab()) || isHidden()) {
            return;
        }
        focusTopBarSafe();
    }

    private final boolean isDownloadStripVisible() {
        View view = this.layoutBrowserDownloadStrip;
        if (view == null) {
            return false;
        }
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
            view = null;
        }
        return view.getVisibility() == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isDownloadStripFocused() {
        if (!isDownloadStripVisible()) {
            return false;
        }
        View view = this.layoutBrowserDownloadStrip;
        ImageButton imageButton = null;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
            view = null;
        }
        if (view.hasFocus()) {
            return true;
        }
        View view2 = this.layoutBrowserDownloadInfo;
        if (view2 != null) {
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadInfo");
                view2 = null;
            }
            if (view2.hasFocus()) {
                return true;
            }
        }
        TextView textView = this.btnBrowserDownloadAction;
        if (textView != null) {
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                textView = null;
            }
            if (textView.hasFocus()) {
                return true;
            }
        }
        ImageButton imageButton2 = this.btnBrowserDownloadCancel;
        if (imageButton2 == null) {
            return false;
        }
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadCancel");
        } else {
            imageButton = imageButton2;
        }
        return imageButton.hasFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean requestDownloadStripFocus() {
        if (!isDownloadStripVisible()) {
            return false;
        }
        View view = this.layoutBrowserDownloadInfo;
        ImageButton imageButton = null;
        if (view != null) {
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadInfo");
                view = null;
            }
            if (view.requestFocus()) {
                return true;
            }
        }
        TextView textView = this.btnBrowserDownloadAction;
        if (textView != null) {
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                textView = null;
            }
            if (textView.getVisibility() == 0) {
                TextView textView2 = this.btnBrowserDownloadAction;
                if (textView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                    textView2 = null;
                }
                if (textView2.requestFocus()) {
                    return true;
                }
            }
        }
        ImageButton imageButton2 = this.btnBrowserDownloadCancel;
        if (imageButton2 != null) {
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadCancel");
            } else {
                imageButton = imageButton2;
            }
            if (imageButton.requestFocus()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void focusTopBarSafe() {
        GeckoView geckoView;
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null && (geckoView = currentTab.getGeckoView()) != null) {
            geckoView.clearFocus();
        }
        if (requestDownloadStripFocus()) {
            return;
        }
        LinearLayout linearLayout = this.layoutShortcutChips;
        ImageButton imageButton = null;
        LinearLayout linearLayout2 = null;
        if (linearLayout != null) {
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                linearLayout = null;
            }
            if (linearLayout.getChildCount() > 0) {
                LinearLayout linearLayout3 = this.layoutShortcutChips;
                if (linearLayout3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                } else {
                    linearLayout2 = linearLayout3;
                }
                linearLayout2.getChildAt(0).requestFocus();
                return;
            }
        }
        ImageButton imageButton2 = this.btnHome;
        if (imageButton2 != null) {
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnHome");
            } else {
                imageButton = imageButton2;
            }
            imageButton.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void requestSafeInitialTabFocus(BrowserTab tab) {
        GeckoView geckoView;
        if (!isTabPageInteractive(tab)) {
            focusTopBarSafe();
        } else {
            if (tab == null || (geckoView = tab.getGeckoView()) == null) {
                return;
            }
            geckoView.requestFocus();
        }
    }

    public final void loadUrlFromHub(String url) {
        String str;
        Intrinsics.checkNotNullParameter(url, "url");
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null) {
            str = url;
            currentTab = createNewTab$default(this, str, true, false, null, 12, null);
        } else {
            str = url;
        }
        loadUrlInTab$default(this, currentTab, str, null, 4, null);
    }

    private final String getLocalizedHomeUrl() {
        String lowerCase;
        Context context = getContext();
        if (context == null) {
            return "resource://android/assets/browser_home.html#lang=tr";
        }
        String savedLanguageTag = AppLanguageManager.INSTANCE.getSavedLanguageTag(context);
        if (Intrinsics.areEqual(savedLanguageTag, "system")) {
            Locale locale = AppCompatDelegate.getApplicationLocales().get(0);
            Locale locale2 = context.getResources().getConfiguration().getLocales().get(0);
            if (locale == null) {
                locale = locale2;
            }
            String language = locale.getLanguage();
            Intrinsics.checkNotNullExpressionValue(language, "getLanguage(...)");
            lowerCase = language.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = savedLanguageTag.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        }
        if (!SetsKt.setOf((Object[]) new String[]{"tr", "en", "fr", "de", "es", "it", "pt", "sv", "bg", "ro", "nl", "el", "ja", "ru", AppLanguageManager.LANGUAGE_AZERBAIJANI, "ka"}).contains(lowerCase)) {
            lowerCase = "tr";
        }
        return "resource://android/assets/browser_home.html#lang=" + lowerCase;
    }

    static /* synthetic */ void loadUrlInTab$default(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, String str, String str2, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        webBrowserFragment.loadUrlInTab(browserTab, str, str2);
    }

    private final void loadUrlInTab(BrowserTab tab, String rawUrl, String refererUrl) {
        Companion companion = INSTANCE;
        String strNormalizeHomeUrlIfNeeded = companion.normalizeHomeUrlIfNeeded(rawUrl);
        String str = null;
        String strExtractVideoId = !this.isAutoDispatchMode ? YouTubeHelper.INSTANCE.extractVideoId(strNormalizeHomeUrlIfNeeded) : null;
        if (strExtractVideoId != null && shouldInterceptYouTubeIdNow(strExtractVideoId)) {
            openYouTubePlayer$default(this, strExtractVideoId, null, null, null, 14, null);
            return;
        }
        boolean z = isYouTubeWebUrl(strNormalizeHomeUrlIfNeeded) && !tab.getManualDesktopOverrideForYouTube();
        if (z) {
            strNormalizeHomeUrlIfNeeded = toLightweightYouTubeUrl(strNormalizeHomeUrlIfNeeded);
        }
        int iIsDesktopMode = z ? 0 : tab.isDesktopMode();
        boolean z2 = companion.isHomePage(strNormalizeHomeUrlIfNeeded) && !Intrinsics.areEqual(strNormalizeHomeUrlIfNeeded, "about:blank");
        if (z2) {
            strNormalizeHomeUrlIfNeeded = getLocalizedHomeUrl();
        }
        if (!Intrinsics.areEqual(normalizePageComparisonUrl(strNormalizeHomeUrlIfNeeded), normalizePageComparisonUrl(tab.getUrl()))) {
            resetTabMediaState$default(this, tab, strNormalizeHomeUrlIfNeeded, false, 4, null);
        }
        tab.setUrl(strNormalizeHomeUrlIfNeeded);
        tab.setPageLoading(!z2);
        tab.setHasLoadError(false);
        tab.setPageNavReady(z2);
        tab.getSession().getSettings().setUserAgentMode(iIsDesktopMode);
        tab.getSession().getSettings().setViewportMode(iIsDesktopMode);
        if (refererUrl != null && StringsKt.startsWith(refererUrl, ProxyConfig.MATCH_HTTP, true)) {
            str = refererUrl;
        }
        if (str != null) {
            tab.getSession().load(new GeckoSession.Loader().uri(strNormalizeHomeUrlIfNeeded).referrer(str));
        } else {
            tab.getSession().loadUri(strNormalizeHomeUrlIfNeeded);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void switchToTab(final int index) throws Throwable {
        LinearLayout linearLayout;
        if (index < 0 || index >= this.tabs.size()) {
            return;
        }
        this.activeTabIndex = index;
        Iterator<T> it = this.tabs.iterator();
        int i = 0;
        while (true) {
            linearLayout = null;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            BrowserTab browserTab = (BrowserTab) next;
            if (i == index) {
                browserTab.getGeckoView().setVisibility(0);
                browserTab.getSession().setActive(true);
                requestSafeInitialTabFocus(browserTab);
                this.currentPageUrl = browserTab.getUrl();
                EditText editText = this.etUrl;
                if (editText == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                    editText = null;
                }
                if (!editText.hasFocus()) {
                    EditText editText2 = this.etUrl;
                    if (editText2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                        editText2 = null;
                    }
                    editText2.setText(getDisplayUrl(browserTab.getUrl()));
                }
                updateNavButtons();
                if (INSTANCE.isHomePage(browserTab.getUrl())) {
                    updateBookmarkIcon(null);
                } else {
                    updateBookmarkIcon(browserTab.getUrl());
                }
                updatePlayButtonState();
                updateDesktopButtonState(browserTab.isDesktopMode());
            } else {
                browserTab.getGeckoView().setVisibility(8);
                browserTab.getSession().setActive(false);
            }
            i = i2;
        }
        renderTabs();
        LinearLayout linearLayout2 = this.layoutBrowserTabs;
        if (linearLayout2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
        } else {
            linearLayout = linearLayout2;
        }
        linearLayout.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                WebBrowserFragment.switchToTab$lambda$1(this.f$0, index);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void switchToTab$lambda$1(WebBrowserFragment webBrowserFragment, int i) {
        HorizontalScrollView horizontalScrollView;
        LinearLayout linearLayout = webBrowserFragment.layoutBrowserTabs;
        HorizontalScrollView horizontalScrollView2 = null;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
            linearLayout = null;
        }
        View childAt = linearLayout.getChildAt(i);
        if (childAt == null || (horizontalScrollView = webBrowserFragment.scrollBrowserTabs) == null) {
            return;
        }
        if (horizontalScrollView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("scrollBrowserTabs");
        } else {
            horizontalScrollView2 = horizontalScrollView;
        }
        horizontalScrollView2.smoothScrollTo(RangesKt.coerceAtLeast(childAt.getLeft() - 40, 0), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeTab(int index) throws Throwable {
        if (index >= 0 && index < this.tabs.size()) {
            FrameLayout frameLayout = null;
            if (this.tabs.size() <= 1) {
                BrowserTab browserTab = this.tabs.get(0);
                browserTab.setUrl(DEFAULT_HOME_URL);
                String string = getString(R.string.ui_ana_sayfa);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                browserTab.setTitle(string);
                browserTab.getSniffedVideos().clear();
                browserTab.getSniffedSubtitles().clear();
                browserTab.setDetectedPlayerIframeUrl(null);
                loadUrlInTab$default(this, browserTab, DEFAULT_HOME_URL, null, 4, null);
                renderTabs();
                updatePlayButtonState();
                Toast.makeText(requireContext(), R.string.ui_browser_tab_reset, 0).show();
                return;
            }
            BrowserTab browserTabRemove = this.tabs.remove(index);
            try {
                browserTabRemove.getSession().stop();
                browserTabRemove.getSession().setActive(false);
                browserTabRemove.getGeckoView().releaseSession();
                browserTabRemove.getSession().close();
                FrameLayout frameLayout2 = this.layoutWebViewContainer;
                if (frameLayout2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutWebViewContainer");
                } else {
                    frameLayout = frameLayout2;
                }
                frameLayout.removeView(browserTabRemove.getGeckoView());
            } catch (Exception e) {
                Log.w(this.TAG, "Sekme kapatılırken hata: " + e.getMessage());
            }
            if (this.activeTabIndex >= this.tabs.size()) {
                this.activeTabIndex = this.tabs.size() - 1;
            } else {
                int i = this.activeTabIndex;
                if (index < i) {
                    this.activeTabIndex = i - 1;
                }
            }
            switchToTab(this.activeTabIndex);
            updateTabCounterBadge();
            Toast.makeText(requireContext(), getString(R.string.ui_browser_close_tab), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void renderTabs() {
        String string;
        Object objM11376constructorimpl;
        updateTabCounterBadge();
        LinearLayout linearLayout = this.layoutBrowserTabs;
        if (linearLayout == null) {
            return;
        }
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        Context context = getContext();
        if (context == null) {
            return;
        }
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        final int i = 0;
        for (Object obj : this.tabs) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            BrowserTab browserTab = (BrowserTab) obj;
            int i3 = R.layout.item_browser_tab;
            LinearLayout linearLayout2 = this.layoutBrowserTabs;
            if (linearLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                linearLayout2 = null;
            }
            final View viewInflate = layoutInflaterFrom.inflate(i3, (ViewGroup) linearLayout2, false);
            View viewFindViewById = viewInflate.findViewById(R.id.tab_root);
            View viewFindViewById2 = viewInflate.findViewById(R.id.layout_tab_content);
            TextView textView = (TextView) viewInflate.findViewById(R.id.tab_title);
            final ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.tab_btn_close);
            ImageView imageView = (ImageView) viewInflate.findViewById(R.id.tab_icon);
            boolean z = i == this.activeTabIndex;
            viewFindViewById.setSelected(z);
            viewFindViewById.setActivated(z);
            if (INSTANCE.isHomePage(browserTab.getUrl())) {
                string = getString(R.string.ui_ana_sayfa);
            } else if (!StringsKt.isBlank(browserTab.getTitle()) && !Intrinsics.areEqual(browserTab.getTitle(), "about:blank")) {
                string = browserTab.getTitle();
            } else if (StringsKt.isBlank(browserTab.getUrl()) || Intrinsics.areEqual(browserTab.getUrl(), "about:blank")) {
                string = getString(R.string.ui_browser_new_tab);
            } else {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment = this;
                    String host = Uri.parse(browserTab.getUrl()).getHost();
                    if (host == null) {
                        host = browserTab.getUrl();
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(host);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                String url = browserTab.getUrl();
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = url;
                }
                string = (String) objM11376constructorimpl;
            }
            Intrinsics.checkNotNull(string);
            textView.setText(string);
            if (z) {
                textView.setTextColor(Color.parseColor("#00E5FF"));
                imageView.setColorFilter(Color.parseColor("#00E5FF"));
            } else {
                textView.setTextColor(Color.parseColor("#A0A5BD"));
                imageView.setColorFilter(Color.parseColor("#6A718E"));
            }
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda109
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws Throwable {
                    this.f$0.switchToTab(i);
                }
            });
            viewFindViewById2.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda110
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return WebBrowserFragment.renderTabs$lambda$0$2(this.f$0, i, view);
                }
            });
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda111
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws Throwable {
                    this.f$0.closeTab(i);
                }
            });
            viewFindViewById2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda112
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z2) {
                    WebBrowserFragment.renderTabs$lambda$0$4(this.f$0, viewInflate, view, z2);
                }
            });
            imageButton.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda113
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z2) {
                    WebBrowserFragment.renderTabs$lambda$0$5(imageButton, this, viewInflate, view, z2);
                }
            });
            LinearLayout linearLayout3 = this.layoutBrowserTabs;
            if (linearLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                linearLayout3 = null;
            }
            linearLayout3.addView(viewInflate);
            i = i2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean renderTabs$lambda$0$2(WebBrowserFragment webBrowserFragment, int i, View view) throws Throwable {
        webBrowserFragment.closeTab(i);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderTabs$lambda$0$4(WebBrowserFragment webBrowserFragment, View view, View view2, boolean z) {
        HorizontalScrollView horizontalScrollView;
        if (!z || (horizontalScrollView = webBrowserFragment.scrollBrowserTabs) == null) {
            return;
        }
        if (horizontalScrollView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("scrollBrowserTabs");
            horizontalScrollView = null;
        }
        horizontalScrollView.scrollTo(RangesKt.coerceAtLeast(view.getLeft() - 50, 0), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderTabs$lambda$0$5(ImageButton imageButton, WebBrowserFragment webBrowserFragment, View view, View view2, boolean z) {
        if (z) {
            imageButton.setColorFilter(Color.parseColor("#FF3B30"));
            HorizontalScrollView horizontalScrollView = webBrowserFragment.scrollBrowserTabs;
            if (horizontalScrollView != null) {
                if (horizontalScrollView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("scrollBrowserTabs");
                    horizontalScrollView = null;
                }
                horizontalScrollView.scrollTo(RangesKt.coerceAtLeast(view.getLeft() - 50, 0), 0);
                return;
            }
            return;
        }
        imageButton.clearColorFilter();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isSameDomain(String host1, String host2) {
        String lowerCase = host1.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strRemovePrefix = StringsKt.removePrefix(lowerCase, (CharSequence) "www.");
        String lowerCase2 = host2.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String strRemovePrefix2 = StringsKt.removePrefix(lowerCase2, (CharSequence) "www.");
        if (Intrinsics.areEqual(strRemovePrefix, strRemovePrefix2)) {
            return true;
        }
        if (!StringsKt.endsWith$default(strRemovePrefix, "." + strRemovePrefix2, false, 2, (Object) null)) {
            if (!StringsKt.endsWith$default(strRemovePrefix2, "." + strRemovePrefix, false, 2, (Object) null)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showQuickActionDialog() {
        String string;
        Context context = getContext();
        if (context == null) {
            return;
        }
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = getResources().getDisplayMetrics().density;
        int i = (int) (20 * f);
        int i2 = (int) (10 * f);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(i, i, i, i);
        linearLayout.setBackgroundColor(Color.parseColor("#151C28"));
        TextView textView = new TextView(context);
        textView.setText(getString(R.string.ui_browser_quick_actions_title));
        textView.setTextSize(18.0f);
        textView.setTextColor(Color.parseColor("#00E5FF"));
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setPadding(0, 0, 0, (int) (12 * f));
        linearLayout.addView(textView);
        String string2 = getString(R.string.ui_browser_qa_open_player);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string2, "🎬", true, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda63
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$3(this.f$0);
            }
        });
        WebWatchHistoryManager.Companion companion = WebWatchHistoryManager.INSTANCE;
        BrowserTab currentTab = getCurrentTab();
        String strCleanWebTitle = companion.cleanWebTitle(currentTab != null ? currentTab.getTitle() : null);
        if (StringsKt.isBlank(strCleanWebTitle)) {
            strCleanWebTitle = "Web Video";
        }
        VideoDownloadManager.DownloadStatus status = VideoDownloadManager.INSTANCE.getStatus(strCleanWebTitle);
        if (status instanceof VideoDownloadManager.DownloadStatus.Downloading) {
            string = getString(R.string.ui_browser_qa_download_progress_format, Integer.valueOf(((VideoDownloadManager.DownloadStatus.Downloading) status).getPercent()));
        } else {
            string = status instanceof VideoDownloadManager.DownloadStatus.Connecting ? getString(R.string.ui_browser_qa_download_connecting) : getString(R.string.ui_browser_qa_download);
        }
        Intrinsics.checkNotNull(string);
        Button buttonShowQuickActionDialog$makeTvButton2 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string, "⬇️", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda74
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$5(this.f$0);
            }
        });
        String string3 = getString(this.isMouseModeActive ? R.string.ui_browser_qa_mouse_off : R.string.ui_browser_qa_mouse_on);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton3 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string3, "🖱️", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda85
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$6(this.f$0);
            }
        });
        String string4 = getString(this.isFullScreenWebMode ? R.string.ui_browser_qa_fullscreen_exit : R.string.ui_browser_qa_fullscreen_enter);
        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton4 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string4, "🖥️", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda96
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$7(this.f$0);
            }
        });
        String string5 = getString(R.string.ui_browser_qa_focus_bottom_nav);
        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton5 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string5, "📱", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda107
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$8(alertDialogCreate, this);
            }
        });
        String string6 = getString(R.string.ui_browser_qa_clear_and_search);
        Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton6 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string6, "🗑️", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda118
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$9(this.f$0);
            }
        });
        String string7 = getString(R.string.ui_browser_qa_edit_url);
        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton7 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string7, "✏️", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$10(this.f$0);
            }
        });
        String string8 = getString(R.string.ui_browser_bookmarks);
        Intrinsics.checkNotNullExpressionValue(string8, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton8 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string8, "📑", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$11(this.f$0);
            }
        });
        String string9 = getString(R.string.ui_browser_history_title);
        Intrinsics.checkNotNullExpressionValue(string9, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton9 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string9, "🕒", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$12(this.f$0);
            }
        });
        String string10 = getString(R.string.common_cancel);
        Intrinsics.checkNotNullExpressionValue(string10, "getString(...)");
        Button buttonShowQuickActionDialog$makeTvButton10 = showQuickActionDialog$makeTvButton(context, f, i2, alertDialogCreate, string10, "✕", false, new Function0() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WebBrowserFragment.showQuickActionDialog$lambda$13(alertDialogCreate);
            }
        });
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton2);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton3);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton4);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton5);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton6);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton7);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton8);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton9);
        linearLayout.addView(buttonShowQuickActionDialog$makeTvButton10);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFocusable(false);
        scrollView.setDescendantFocusability(262144);
        scrollView.addView(linearLayout);
        alertDialogCreate.setView(scrollView);
        alertDialogCreate.show();
        buttonShowQuickActionDialog$makeTvButton.requestFocus();
    }

    private static final Button showQuickActionDialog$makeTvButton(Context context, float f, int i, final AlertDialog alertDialog, String str, String str2, boolean z, final Function0<Unit> function0) {
        Button button = new Button(context);
        button.setText(str2 + "  " + str);
        button.setTextSize(15.0f);
        button.setTextColor(-1);
        button.setFocusable(true);
        button.setFocusableInTouchMode(false);
        button.setBackgroundResource(z ? R.drawable.bg_nav_item_active : R.drawable.bg_nav_item_selector);
        int i2 = (int) (16 * f);
        int i3 = (int) (12 * f);
        button.setPadding(i2, i3, i2, i3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = i;
        button.setLayoutParams(layoutParams);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda61
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showQuickActionDialog$makeTvButton$lambda$2$1(alertDialog, function0, view);
            }
        });
        return button;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showQuickActionDialog$makeTvButton$lambda$2$1(AlertDialog alertDialog, Function0 function0, View view) {
        alertDialog.dismiss();
        function0.invoke();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$3(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.handlePlayInPlayerClick();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$5(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.handleDownloadVideoClick();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$6(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.toggleMouseMode$app_release(Boolean.valueOf(!webBrowserFragment.isMouseModeActive));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$7(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.toggleFullScreenWebMode(!webBrowserFragment.isFullScreenWebMode);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$8(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment) {
        GeckoView geckoView;
        alertDialog.dismiss();
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        if (currentTab != null && (geckoView = currentTab.getGeckoView()) != null) {
            geckoView.clearFocus();
        }
        FragmentActivity activity = webBrowserFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.requestBottomNavFocus();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$9(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.focusUrlInput(true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$10(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.focusUrlInput(false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$11(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.showBookmarksDialog();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$12(WebBrowserFragment webBrowserFragment) {
        webBrowserFragment.showHistoryDialog();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showQuickActionDialog$lambda$13(AlertDialog alertDialog) {
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showZoomLevelDialog() {
        Integer next;
        final Context context = getContext();
        if (context == null) {
            return;
        }
        final int[] iArr = {30, 35, 40, 45, 50, 60, 65, 75, 80, 90, 100, WebRequestError.ERROR_OFFLINE, GapComposerKt.nodeKey};
        String[] strArr = {getString(R.string.ui_browser_zoom_30), getString(R.string.ui_browser_zoom_35), getString(R.string.ui_browser_zoom_40), getString(R.string.ui_browser_zoom_45), getString(R.string.ui_browser_zoom_50), getString(R.string.ui_browser_zoom_60), getString(R.string.ui_browser_zoom_65), getString(R.string.ui_browser_zoom_75), getString(R.string.ui_browser_zoom_80), getString(R.string.ui_browser_zoom_90), getString(R.string.ui_browser_zoom_100), getString(R.string.ui_browser_zoom_115), getString(R.string.ui_browser_zoom_125)};
        final int savedZoomPercent = GhostGeckoRuntimeManager.INSTANCE.getSavedZoomPercent(context);
        Iterator<Integer> it = ArraysKt.getIndices(iArr).iterator();
        if (it.hasNext()) {
            next = it.next();
            if (it.hasNext()) {
                int iAbs = Math.abs(iArr[next.intValue()] - savedZoomPercent);
                do {
                    Integer next2 = it.next();
                    int iAbs2 = Math.abs(iArr[next2.intValue()] - savedZoomPercent);
                    if (iAbs > iAbs2) {
                        next = next2;
                        iAbs = iAbs2;
                    }
                } while (it.hasNext());
            }
        } else {
            next = null;
        }
        Integer num = next;
        new AlertDialog.Builder(context).setTitle(R.string.ui_browser_zoom_dialog_title).setSingleChoiceItems(strArr, num != null ? num.intValue() : 8, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WebBrowserFragment.showZoomLevelDialog$lambda$1(iArr, savedZoomPercent, context, this, dialogInterface, i);
            }
        }).setNegativeButton(getString(R.string.common_cancel), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showZoomLevelDialog$lambda$1(int[] iArr, int i, Context context, final WebBrowserFragment webBrowserFragment, DialogInterface dialogInterface, int i2) {
        BrowserTab browserTab;
        View view;
        int i3 = (i2 < 0 || i2 >= iArr.length) ? 80 : iArr[i2];
        boolean z = i3 != i;
        GhostGeckoRuntimeManager.INSTANCE.setSavedZoomPercent(context, i3);
        TextView textView = webBrowserFragment.btnBrowserZoom;
        if (textView != null) {
            textView.setText(webBrowserFragment.getString(R.string.ui_browser_zoom_percent_format, Integer.valueOf(i3)));
        }
        if (z && (browserTab = (BrowserTab) CollectionsKt.getOrNull(webBrowserFragment.tabs, webBrowserFragment.activeTabIndex)) != null && !StringsKt.isBlank(browserTab.getUrl()) && !Intrinsics.areEqual(browserTab.getUrl(), "about:blank") && (view = webBrowserFragment.getView()) != null) {
            view.postDelayed(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda40
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    WebBrowserFragment.showZoomLevelDialog$lambda$1$1(this.f$0);
                }
            }, 120L);
        }
        Toast.makeText(context, webBrowserFragment.getString(R.string.ui_browser_zoom_applied_format, Integer.valueOf(i3)), 0).show();
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showZoomLevelDialog$lambda$1$1(WebBrowserFragment webBrowserFragment) throws Throwable {
        BrowserTab browserTab;
        GeckoSession session;
        if (!webBrowserFragment.isAdded() || (browserTab = (BrowserTab) CollectionsKt.getOrNull(webBrowserFragment.tabs, webBrowserFragment.activeTabIndex)) == null || (session = browserTab.getSession()) == null) {
            return;
        }
        session.reload();
    }

    public final void toggleFullScreenWebMode(boolean enable) {
        CustomBottomNavBar bottomNavigation$app_release;
        CustomBottomNavBar bottomNavigation$app_release2;
        this.isFullScreenWebMode = enable;
        FragmentActivity activity = getActivity();
        ImageButton imageButton = null;
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (this.isFullScreenWebMode) {
            View view = this.topBarLayout;
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
                view = null;
            }
            view.setVisibility(8);
            if (mainActivity != null && (bottomNavigation$app_release2 = mainActivity.getBottomNavigation$app_release()) != null) {
                bottomNavigation$app_release2.setVisibility(8);
            }
            ImageButton imageButton2 = this.btnExitFullscreen;
            if (imageButton2 != null) {
                if (imageButton2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnExitFullscreen");
                    imageButton2 = null;
                }
                imageButton2.setVisibility(0);
                ImageButton imageButton3 = this.btnExitFullscreen;
                if (imageButton3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnExitFullscreen");
                } else {
                    imageButton = imageButton3;
                }
                imageButton.bringToFront();
            }
            Toast.makeText(requireContext(), getString(R.string.ui_browser_fullscreen_hint), 0).show();
            return;
        }
        View view2 = this.topBarLayout;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
            view2 = null;
        }
        view2.setVisibility(0);
        if (mainActivity != null && (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) != null) {
            bottomNavigation$app_release.setVisibility(0);
        }
        ImageButton imageButton4 = this.btnExitFullscreen;
        if (imageButton4 != null) {
            if (imageButton4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnExitFullscreen");
            } else {
                imageButton = imageButton4;
            }
            imageButton.setVisibility(8);
        }
    }

    public static /* synthetic */ void toggleMouseMode$app_release$default(WebBrowserFragment webBrowserFragment, Boolean bool, int i, Object obj) {
        if ((i & 1) != 0) {
            bool = null;
        }
        webBrowserFragment.toggleMouseMode$app_release(bool);
    }

    public final void toggleMouseMode$app_release(Boolean enable) {
        boolean zBooleanValue;
        this.longOkHandler.removeCallbacks(this.longOkRunnable);
        this.isLongOkTriggered = false;
        if (enable != null) {
            zBooleanValue = enable.booleanValue();
        } else {
            zBooleanValue = !this.isMouseModeActive;
        }
        if (this.isMouseModeActive == zBooleanValue) {
            return;
        }
        this.isMouseModeActive = zBooleanValue;
        View view = null;
        if (zBooleanValue) {
            FrameLayout frameLayout = this.layoutMouseOverlay;
            if (frameLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
                frameLayout = null;
            }
            frameLayout.setVisibility(0);
            View view2 = this.btnBrowserMouse;
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
                view2 = null;
            }
            ImageView imageView = (ImageView) view2.findViewById(R.id.iv_browser_mouse_icon);
            if (imageView != null) {
                imageView.setColorFilter(Color.parseColor("#00E5FF"));
            }
            View view3 = this.btnBrowserMouse;
            if (view3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
                view3 = null;
            }
            view3.setBackgroundResource(R.drawable.bg_nav_item_active);
            FrameLayout frameLayout2 = this.layoutMouseOverlay;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
                frameLayout2 = null;
            }
            Integer numValueOf = Integer.valueOf(frameLayout2.getWidth());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            int iIntValue = numValueOf != null ? numValueOf.intValue() : getResources().getDisplayMetrics().widthPixels;
            FrameLayout frameLayout3 = this.layoutMouseOverlay;
            if (frameLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
                frameLayout3 = null;
            }
            Integer numValueOf2 = Integer.valueOf(frameLayout3.getHeight());
            if (numValueOf2.intValue() <= 0) {
                numValueOf2 = null;
            }
            int iIntValue2 = numValueOf2 != null ? numValueOf2.intValue() : getResources().getDisplayMetrics().heightPixels;
            this.cursorX = iIntValue / 2.0f;
            this.cursorY = iIntValue2 / 2.0f;
            ImageView imageView2 = this.ivMouseCursor;
            if (imageView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                imageView2 = null;
            }
            imageView2.setX(this.cursorX);
            ImageView imageView3 = this.ivMouseCursor;
            if (imageView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                imageView3 = null;
            }
            imageView3.setY(this.cursorY);
            View view4 = this.layoutMouseHud;
            if (view4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseHud");
                view4 = null;
            }
            view4.setAlpha(1.0f);
            View view5 = this.layoutMouseHud;
            if (view5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseHud");
                view5 = null;
            }
            view5.setVisibility(0);
            View view6 = this.layoutMouseHud;
            if (view6 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseHud");
                view6 = null;
            }
            view6.removeCallbacks(this.hideHudRunnable);
            View view7 = this.layoutMouseHud;
            if (view7 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseHud");
            } else {
                view = view7;
            }
            view.postDelayed(this.hideHudRunnable, 5000L);
            GeckoView activeWebView = getActiveWebView();
            if (activeWebView != null) {
                activeWebView.requestFocus();
            }
            Toast.makeText(requireContext(), getString(R.string.ui_browser_mouse_mode_on), 0).show();
            return;
        }
        FrameLayout frameLayout4 = this.layoutMouseOverlay;
        if (frameLayout4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
            frameLayout4 = null;
        }
        frameLayout4.setVisibility(8);
        View view8 = this.btnBrowserMouse;
        if (view8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
            view8 = null;
        }
        ImageView imageView4 = (ImageView) view8.findViewById(R.id.iv_browser_mouse_icon);
        if (imageView4 != null) {
            imageView4.clearColorFilter();
        }
        View view9 = this.btnBrowserMouse;
        if (view9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
        } else {
            view = view9;
        }
        view.setBackgroundResource(R.drawable.bg_osd_btn_accent);
        this.isUpPressed = false;
        this.isDownPressed = false;
        this.isLeftPressed = false;
        this.isRightPressed = false;
        this.isOkPressed = false;
        this.pressStartTime = 0L;
        this.mouseSpeed = this.MIN_MOUSE_SPEED;
        this.mouseTickerHandler.removeCallbacks(this.mouseTickerRunnable);
        Toast.makeText(requireContext(), getString(R.string.ui_browser_mouse_mode_off), 0).show();
    }

    private final void scrollGeckoBy(BrowserTab tab, int dxPx, int dyPx) {
        if (tab == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            tab.getSession().getPanZoomController().scrollBy(ScreenLength.fromPixels(dxPx), ScreenLength.fromPixels(dyPx));
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateCursorPosition(float dx, float dy) {
        float f;
        FrameLayout frameLayout = this.layoutMouseOverlay;
        ImageView imageView = null;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
            frameLayout = null;
        }
        Integer numValueOf = Integer.valueOf(frameLayout.getWidth());
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            FrameLayout frameLayout2 = this.layoutMouseOverlay;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
                frameLayout2 = null;
            }
            Integer numValueOf2 = Integer.valueOf(frameLayout2.getHeight());
            if (numValueOf2.intValue() <= 0) {
                numValueOf2 = null;
            }
            if (numValueOf2 != null) {
                int iIntValue2 = numValueOf2.intValue();
                float f2 = this.cursorX + dx;
                ImageView imageView2 = this.ivMouseCursor;
                if (imageView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                    imageView2 = null;
                }
                int i = 0;
                this.cursorX = RangesKt.coerceIn(f2, 0.0f, RangesKt.coerceAtLeast(iIntValue - imageView2.getWidth(), 0));
                float f3 = this.cursorY + dy;
                ImageView imageView3 = this.ivMouseCursor;
                if (imageView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                    imageView3 = null;
                }
                this.cursorY = RangesKt.coerceIn(f3, 0.0f, RangesKt.coerceAtLeast(iIntValue2 - imageView3.getHeight(), 0));
                ImageView imageView4 = this.ivMouseCursor;
                if (imageView4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                    imageView4 = null;
                }
                imageView4.setX(this.cursorX);
                ImageView imageView5 = this.ivMouseCursor;
                if (imageView5 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                    imageView5 = null;
                }
                imageView5.setY(this.cursorY);
                if (this.isOkPressed) {
                    dispatchMouseClick(2);
                }
                BrowserTab currentTab = getCurrentTab();
                if (currentTab == null) {
                    return;
                }
                GeckoView geckoView = currentTab.getGeckoView();
                int[] iArr = new int[2];
                int[] iArr2 = new int[2];
                geckoView.getLocationOnScreen(iArr);
                FrameLayout frameLayout3 = this.layoutMouseOverlay;
                if (frameLayout3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
                    frameLayout3 = null;
                }
                frameLayout3.getLocationOnScreen(iArr2);
                int i2 = iArr[0] - iArr2[0];
                int i3 = iArr[1] - iArr2[1];
                int width = geckoView.getWidth() + i2;
                int height = geckoView.getHeight() + i3;
                ImageView imageView6 = this.ivMouseCursor;
                if (imageView6 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                    imageView6 = null;
                }
                float height2 = iIntValue2 - imageView6.getHeight();
                ImageView imageView7 = this.ivMouseCursor;
                if (imageView7 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                } else {
                    imageView = imageView7;
                }
                float width2 = iIntValue - imageView.getWidth();
                long jUptimeMillis = this.pressStartTime > 0 ? SystemClock.uptimeMillis() - this.pressStartTime : 0L;
                if (jUptimeMillis > 800) {
                    f = 2.5f;
                } else {
                    f = jUptimeMillis > 350 ? 1.8f : 1.2f;
                }
                int iCoerceIn = RangesKt.coerceIn((int) (this.mouseSpeed * 4.5f * f), 45, 180);
                int iCoerceIn2 = RangesKt.coerceIn((int) (this.mouseSpeed * 3.0f * f), 35, 120);
                float f4 = this.cursorY;
                if ((f4 < height2 - 20.0f && f4 < height - 90.0f) || (!this.isDownPressed && dy <= 0.0f)) {
                    iCoerceIn = ((f4 <= ((float) i3) + 75.0f || f4 <= 20.0f) && (this.isUpPressed || dy < 0.0f)) ? -iCoerceIn : 0;
                }
                float f5 = this.cursorX;
                if ((f5 >= width2 - 20.0f || f5 >= width - 75.0f) && (this.isRightPressed || dx > 0.0f)) {
                    i = iCoerceIn2;
                } else if ((f5 <= i2 + 75.0f || f5 <= 20.0f) && (this.isLeftPressed || dx < 0.0f)) {
                    i = -iCoerceIn2;
                }
                if (i == 0 && iCoerceIn == 0) {
                    return;
                }
                scrollGeckoBy(currentTab, i, iCoerceIn);
            }
        }
    }

    private final boolean dispatchMouseClick(int action) {
        GeckoView activeWebView = getActiveWebView();
        int[] iArr = new int[2];
        int[] iArr2 = new int[2];
        int[] iArr3 = new int[2];
        FrameLayout frameLayout = this.layoutMouseOverlay;
        View view = null;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutMouseOverlay");
            frameLayout = null;
        }
        frameLayout.getLocationOnScreen(iArr2);
        long jUptimeMillis = SystemClock.uptimeMillis();
        if (action == 0) {
            this.lastDownTime = jUptimeMillis;
            ImageView imageView = this.ivMouseCursor;
            if (imageView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                imageView = null;
            }
            imageView.animate().scaleX(0.82f).scaleY(0.82f).setDuration(50L).start();
        } else if (action == 1) {
            ImageView imageView2 = this.ivMouseCursor;
            if (imageView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("ivMouseCursor");
                imageView2 = null;
            }
            imageView2.animate().scaleX(1.0f).scaleY(1.0f).setDuration(50L).start();
        }
        View view2 = this.topBarLayout;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
            view2 = null;
        }
        view2.getLocationOnScreen(iArr3);
        float f = this.cursorX - (iArr3[0] - iArr2[0]);
        float f2 = this.cursorY - (iArr3[1] - iArr2[1]);
        if (0.0f <= f2) {
            View view3 = this.topBarLayout;
            if (view3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
                view3 = null;
            }
            if (f2 <= view3.getHeight() && 0.0f <= f) {
                View view4 = this.topBarLayout;
                if (view4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
                    view4 = null;
                }
                if (f <= view4.getWidth()) {
                    MotionEvent motionEventObtain = MotionEvent.obtain(this.lastDownTime, jUptimeMillis, action, f, f2, 0);
                    View view5 = this.topBarLayout;
                    if (view5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
                    } else {
                        view = view5;
                    }
                    boolean zDispatchTouchEvent = view.dispatchTouchEvent(motionEventObtain);
                    motionEventObtain.recycle();
                    return zDispatchTouchEvent;
                }
            }
        }
        if (activeWebView == null) {
            return false;
        }
        activeWebView.getLocationOnScreen(iArr);
        MotionEvent motionEventObtain2 = MotionEvent.obtain(this.lastDownTime, jUptimeMillis, action, this.cursorX - (iArr[0] - iArr2[0]), this.cursorY - (iArr[1] - iArr2[1]), 0);
        motionEventObtain2.setSource(InputDeviceCompat.SOURCE_TOUCHSCREEN);
        boolean zDispatchTouchEvent2 = activeWebView.dispatchTouchEvent(motionEventObtain2);
        motionEventObtain2.recycle();
        return zDispatchTouchEvent2;
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1, reason: invalid class name */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000I\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0007H\u0016J0\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\b\u0010\u000b\u001a\u0004\u0018\u00010\f2\f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000e2\u0006\u0010\u0010\u001a\u00020\u0007H\u0016J \u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u00122\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0015H\u0016J \u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00122\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\fH\u0016J*\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u00122\u0006\u0010\u0004\u001a\u00020\u00052\b\u0010\u0017\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0019\u001a\u00020\u001aH\u0016¨\u0006\u001b"}, d2 = {"com/gunes/tv/WebBrowserFragment$configureGeckoSession$1", "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;", "onCanGoBack", "", "session", "Lorg/mozilla/geckoview/GeckoSession;", "canGoBack", "", "onCanGoForward", "canGoForward", "onLocationChange", ImagesContract.URL, "", "perms", "", "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;", "hasUserGesture", "onLoadRequest", "Lorg/mozilla/geckoview/GeckoResult;", "Lorg/mozilla/geckoview/AllowOrDeny;", "request", "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;", "onNewSession", "uri", "onLoadError", "error", "Lorg/mozilla/geckoview/WebRequestError;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass1 implements GeckoSession.NavigationDelegate {
        final /* synthetic */ BrowserTab $tab;
        final /* synthetic */ WebBrowserFragment this$0;

        AnonymousClass1(BrowserTab browserTab, WebBrowserFragment webBrowserFragment) {
            this.$tab = browserTab;
            this.this$0 = webBrowserFragment;
        }

        @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
        public /* bridge */ /* synthetic */ void onLocationChange(GeckoSession geckoSession, String str, List list, Boolean bool) {
            onLocationChange(geckoSession, str, (List<GeckoSession.PermissionDelegate.ContentPermission>) list, bool.booleanValue());
        }

        @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
        public void onCanGoBack(GeckoSession session, boolean canGoBack) {
            FragmentActivity activity;
            Intrinsics.checkNotNullParameter(session, "session");
            this.$tab.setCanGoBack(canGoBack);
            if (!Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab()) || (activity = this.this$0.getActivity()) == null) {
                return;
            }
            final WebBrowserFragment webBrowserFragment = this.this$0;
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.access$updateNavButtons(webBrowserFragment);
                }
            });
        }

        @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
        public void onCanGoForward(GeckoSession session, boolean canGoForward) {
            FragmentActivity activity;
            Intrinsics.checkNotNullParameter(session, "session");
            this.$tab.setCanGoForward(canGoForward);
            if (!Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab()) || (activity = this.this$0.getActivity()) == null) {
                return;
            }
            final WebBrowserFragment webBrowserFragment = this.this$0;
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.access$updateNavButtons(webBrowserFragment);
                }
            });
        }

        public void onLocationChange(GeckoSession session, String url, List<GeckoSession.PermissionDelegate.ContentPermission> perms, boolean hasUserGesture) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(perms, "perms");
            if (url == null) {
                url = "";
            }
            final String str = url;
            if (StringsKt.isBlank(str) || Intrinsics.areEqual(str, "about:blank")) {
                return;
            }
            BrowserHistoryManager browserHistoryManager = null;
            if (StringsKt.startsWith$default(str, "gunestv://", false, 2, (Object) null)) {
                return;
            }
            String strNormalizePageComparisonUrl = this.this$0.normalizePageComparisonUrl(str);
            String lastCommittedLocationUrl = this.$tab.getLastCommittedLocationUrl();
            String strNormalizePageComparisonUrl2 = this.this$0.normalizePageComparisonUrl(this.$tab.getUrl());
            if (!StringsKt.isBlank(strNormalizePageComparisonUrl) && ((!StringsKt.isBlank(lastCommittedLocationUrl) && !Intrinsics.areEqual(strNormalizePageComparisonUrl, lastCommittedLocationUrl)) || (!StringsKt.isBlank(strNormalizePageComparisonUrl2) && !Intrinsics.areEqual(strNormalizePageComparisonUrl, strNormalizePageComparisonUrl2)))) {
                WebBrowserFragment.resetTabMediaState$default(this.this$0, this.$tab, str, false, 4, null);
            }
            this.$tab.setLastCommittedLocationUrl(strNormalizePageComparisonUrl);
            final String strExtractVideoId = (this.this$0.getIsAutoDispatchMode() || !Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab())) ? null : YouTubeHelper.INSTANCE.extractVideoId(str);
            if (strExtractVideoId != null && this.this$0.shouldInterceptYouTubeIdNow(strExtractVideoId)) {
                FragmentActivity activity = this.this$0.getActivity();
                if (activity != null) {
                    final WebBrowserFragment webBrowserFragment = this.this$0;
                    final BrowserTab browserTab = this.$tab;
                    activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() throws Throwable {
                            WebBrowserFragment.AnonymousClass1.onLocationChange$lambda$2(webBrowserFragment, strExtractVideoId, browserTab);
                        }
                    });
                    return;
                }
                return;
            }
            this.$tab.setUrl(str);
            if (!WebBrowserFragment.INSTANCE.isHomePage(str)) {
                if (!this.this$0.isIncognitoMode && !this.this$0.getIsAutoDispatchMode()) {
                    BrowserHistoryManager browserHistoryManager2 = this.this$0.historyManager;
                    if (browserHistoryManager2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("historyManager");
                    } else {
                        browserHistoryManager = browserHistoryManager2;
                    }
                    browserHistoryManager.recordVisit(str, this.$tab.getTitle());
                }
            } else {
                BrowserTab browserTab2 = this.$tab;
                String string = this.this$0.getString(R.string.ui_ana_sayfa);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                browserTab2.setTitle(string);
                this.$tab.setPageLoading(false);
                this.$tab.setHasLoadError(false);
                this.$tab.setPageNavReady(true);
            }
            FragmentActivity activity2 = this.this$0.getActivity();
            if (activity2 != null) {
                final WebBrowserFragment webBrowserFragment2 = this.this$0;
                final BrowserTab browserTab3 = this.$tab;
                activity2.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda9
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.AnonymousClass1.onLocationChange$lambda$3(webBrowserFragment2, browserTab3, str);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLocationChange$lambda$2(WebBrowserFragment webBrowserFragment, String str, BrowserTab browserTab) throws Throwable {
            if (webBrowserFragment.isAdded()) {
                String title = browserTab.getTitle();
                if (StringsKt.isBlank(title) || StringsKt.equals(title, "YouTube", true)) {
                    title = null;
                }
                WebBrowserFragment.openYouTubePlayer$default(webBrowserFragment, str, title, null, null, 12, null);
                if (browserTab.getCanGoBack()) {
                    browserTab.getSession().goBack();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLocationChange$lambda$3(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, String str) {
            if (webBrowserFragment.isAdded()) {
                if (Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                    webBrowserFragment.currentPageUrl = str;
                    EditText editText = webBrowserFragment.etUrl;
                    if (editText == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                        editText = null;
                    }
                    if (!editText.hasFocus()) {
                        EditText editText2 = webBrowserFragment.etUrl;
                        if (editText2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                            editText2 = null;
                        }
                        editText2.setText(webBrowserFragment.getDisplayUrl(str));
                    }
                    if (WebBrowserFragment.INSTANCE.isHomePage(str)) {
                        webBrowserFragment.updateBookmarkIcon(null);
                    } else {
                        webBrowserFragment.updateBookmarkIcon(str);
                    }
                    webBrowserFragment.updateNavButtons();
                    webBrowserFragment.updatePlayButtonState();
                }
                webBrowserFragment.renderTabs();
            }
        }

        /* JADX WARN: Code restructure failed: missing block: B:104:0x0216, code lost:
        
            if (r9.this$0.isAdOrSpamUrl(r10) != false) goto L105;
         */
        @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public org.mozilla.geckoview.GeckoResult<org.mozilla.geckoview.AllowOrDeny> onLoadRequest(org.mozilla.geckoview.GeckoSession r10, org.mozilla.geckoview.GeckoSession.NavigationDelegate.LoadRequest r11) {
            /*
                Method dump skipped, instruction units count: 955
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment.AnonymousClass1.onLoadRequest(org.mozilla.geckoview.GeckoSession, org.mozilla.geckoview.GeckoSession$NavigationDelegate$LoadRequest):org.mozilla.geckoview.GeckoResult");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$5(WebBrowserFragment webBrowserFragment) {
            GeckoView geckoView;
            BrowserTab currentTab = webBrowserFragment.getCurrentTab();
            if (currentTab != null && (geckoView = currentTab.getGeckoView()) != null) {
                geckoView.clearFocus();
            }
            if (webBrowserFragment.requestDownloadStripFocus()) {
                return;
            }
            LinearLayout linearLayout = webBrowserFragment.layoutShortcutChips;
            ImageButton imageButton = null;
            LinearLayout linearLayout2 = null;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                linearLayout = null;
            }
            if (linearLayout.getChildCount() > 0) {
                LinearLayout linearLayout3 = webBrowserFragment.layoutShortcutChips;
                if (linearLayout3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                } else {
                    linearLayout2 = linearLayout3;
                }
                linearLayout2.getChildAt(0).requestFocus();
                return;
            }
            ImageButton imageButton2 = webBrowserFragment.btnHome;
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnHome");
            } else {
                imageButton = imageButton2;
            }
            imageButton.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$6(WebBrowserFragment webBrowserFragment) {
            if (webBrowserFragment.isAdded()) {
                FragmentActivity activity = webBrowserFragment.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null) {
                    mainActivity.requestBottomNavFocus();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$7(WebBrowserFragment webBrowserFragment) {
            webBrowserFragment.toggleMouseMode$app_release(true);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$8(WebBrowserFragment webBrowserFragment, String str, String str2) {
            FragmentActivity activity = webBrowserFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity == null) {
                return;
            }
            mainActivity.getProviders().add(new Provider.MediaHub(new MediaHubProvider(str, str2, "channels", null, null, null, null, null, null, TypedValues.PositionType.TYPE_PERCENT_HEIGHT, null), "TV"));
            MainActivityProviderRepoKt.saveProviders(mainActivity);
            Toast.makeText(webBrowserFragment.getContext(), webBrowserFragment.getString(R.string.ui_browser_mhub_added_format, str), 1).show();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$9(WebBrowserFragment webBrowserFragment) {
            FragmentActivity activity = webBrowserFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                mainActivity.openYouTubeHub();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$10(WebBrowserFragment webBrowserFragment, String str) {
            Intrinsics.checkNotNull(str);
            webBrowserFragment.loadUrlOrSearch(str);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$11(WebBrowserFragment webBrowserFragment, String str) {
            if (webBrowserFragment.isAdded() && webBrowserFragment.shouldInterceptYouTubeIdNow(str)) {
                WebBrowserFragment.openYouTubePlayer$default(webBrowserFragment, str, null, null, null, 14, null);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$13(WebBrowserFragment webBrowserFragment, String str, BrowserTab browserTab) {
            if (webBrowserFragment.isAdded()) {
                webBrowserFragment.handleMHubPlayInterception(str, browserTab.getTitle());
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$16(WebBrowserFragment webBrowserFragment) {
            if (webBrowserFragment.isAdded()) {
                Toast.makeText(webBrowserFragment.requireContext(), R.string.ui_browser_popup_ad_blocked, 0).show();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$17(WebBrowserFragment webBrowserFragment) {
            if (webBrowserFragment.isAdded()) {
                Toast.makeText(webBrowserFragment.requireContext(), R.string.ui_browser_popup_blocked, 0).show();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadRequest$lambda$18(WebBrowserFragment webBrowserFragment, String str, BrowserTab browserTab) {
            if (webBrowserFragment.isAdded()) {
                WebBrowserFragment.createNewTab$default(webBrowserFragment, str, true, browserTab.isDesktopMode(), null, 8, null);
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
        public GeckoResult<GeckoSession> onNewSession(GeckoSession session, final String uri) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(uri, "uri");
            BrowserAdBlockManager browserAdBlockManager = this.this$0.adBlockManager;
            if (browserAdBlockManager == null) {
                Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
                browserAdBlockManager = null;
            }
            if (browserAdBlockManager.isPopUpShieldEnabled()) {
                Log.d(this.this$0.TAG, "🛡️ onNewSession (Pop-up engellendi): " + uri);
                return GeckoResult.fromValue(null);
            }
            FragmentActivity activity = this.this$0.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = this.this$0;
                final BrowserTab browserTab = this.$tab;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.AnonymousClass1.onNewSession$lambda$19(webBrowserFragment, uri, browserTab);
                    }
                });
            }
            return GeckoResult.fromValue(null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onNewSession$lambda$19(WebBrowserFragment webBrowserFragment, String str, BrowserTab browserTab) {
            if (!webBrowserFragment.isAdded() || StringsKt.isBlank(str) || Intrinsics.areEqual(str, "about:blank")) {
                return;
            }
            WebBrowserFragment.createNewTab$default(webBrowserFragment, str, true, browserTab.isDesktopMode(), null, 8, null);
        }

        @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
        public GeckoResult<String> onLoadError(GeckoSession session, String uri, WebRequestError error) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(error, "error");
            if (uri == null) {
                uri = this.$tab.getUrl();
            }
            String str = uri;
            if (str != null && !StringsKt.isBlank(str) && (StringsKt.startsWith(uri, "gunestv://", true) || WebBrowserFragment.INSTANCE.isHomePage(uri))) {
                return null;
            }
            this.$tab.setHasLoadError(true);
            this.$tab.setPageLoading(false);
            this.$tab.setPageNavReady(false);
            FragmentActivity activity = this.this$0.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = this.this$0;
                final BrowserTab browserTab = this.$tab;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda8
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.AnonymousClass1.onLoadError$lambda$20(webBrowserFragment, browserTab);
                    }
                });
            }
            Log.w(this.this$0.TAG, "GeckoView onLoadError: uri=" + uri + ", category=" + error.category + ", code=" + error.code);
            if (str != null && !StringsKt.isBlank(str) && !WebBrowserFragment.INSTANCE.isHomePage(uri)) {
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this.this$0), Dispatchers.getIO(), null, new WebBrowserFragment$configureGeckoSession$1$onLoadError$2(uri, this.this$0, null), 2, null);
                if (error.category == 2 && (StringsKt.contains((CharSequence) str, (CharSequence) "geil.to", true) || StringsKt.contains((CharSequence) str, (CharSequence) "mhub", true))) {
                    return GeckoResult.fromValue("data:text/html;charset=utf-8," + Uri.encode(this.this$0.buildMHubErrorPageHtml(uri)));
                }
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLoadError$lambda$20(WebBrowserFragment webBrowserFragment, BrowserTab browserTab) {
            CustomBottomNavBar bottomNavigation$app_release;
            if (webBrowserFragment.isAdded() && Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                FragmentActivity activity = webBrowserFragment.getActivity();
                ImageButton imageButton = null;
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity == null || (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) == null || !bottomNavigation$app_release.hasFocus()) {
                    if (!browserTab.getGeckoView().hasFocus()) {
                        FragmentActivity activity2 = webBrowserFragment.getActivity();
                        if ((activity2 != null ? activity2.getCurrentFocus() : null) != null) {
                            return;
                        }
                    }
                    if (webBrowserFragment.btnRefresh != null) {
                        ImageButton imageButton2 = webBrowserFragment.btnRefresh;
                        if (imageButton2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnRefresh");
                        } else {
                            imageButton = imageButton2;
                        }
                        imageButton.requestFocus();
                        return;
                    }
                    webBrowserFragment.focusTopBarSafe();
                }
            }
        }
    }

    private final void configureGeckoSession(GeckoSession session, final BrowserTab tab) {
        session.setNavigationDelegate(new AnonymousClass1(tab, this));
        session.setProgressDelegate(new AnonymousClass2(tab));
        session.setContentDelegate(new C07363(tab));
        session.setScrollDelegate(new GeckoSession.ScrollDelegate() { // from class: com.gunes.tv.WebBrowserFragment.configureGeckoSession.4
            @Override // org.mozilla.geckoview.GeckoSession.ScrollDelegate
            public void onScrollChanged(GeckoSession session2, int scrollX, int scrollY) {
                Intrinsics.checkNotNullParameter(session2, "session");
                tab.setScrollY(scrollY);
            }
        });
        session.setPermissionDelegate(new GeckoSession.PermissionDelegate() { // from class: com.gunes.tv.WebBrowserFragment.configureGeckoSession.5
            @Override // org.mozilla.geckoview.GeckoSession.PermissionDelegate
            public GeckoResult<Integer> onContentPermissionRequest(GeckoSession session2, GeckoSession.PermissionDelegate.ContentPermission perm) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(perm, "perm");
                if (perm.permission == 6) {
                    return GeckoResult.fromValue(1);
                }
                if (perm.permission == 4 || perm.permission == 5) {
                    return GeckoResult.fromValue(Integer.valueOf(WebBrowserFragment.INSTANCE.shouldAllowAutoplayPermission$app_release(WebBrowserFragment.this.getIsAutoDispatchMode(), WebBrowserFragment.this.isPlayerTriggerInProgress) ? 1 : 2));
                }
                return GeckoResult.fromValue(2);
            }
        });
        session.setMediaSessionDelegate(new MediaSession.Delegate() { // from class: com.gunes.tv.WebBrowserFragment.configureGeckoSession.6
            @Override // org.mozilla.geckoview.MediaSession.Delegate
            public void onActivated(GeckoSession session2, MediaSession mediaSession) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(mediaSession, "mediaSession");
                tab.setActiveMediaSession(mediaSession);
                GhostGeckoRuntimeManager.INSTANCE.notifyMediaSessionActive(tab.getUrl(), tab.getNativeMediaDurationSec());
            }

            @Override // org.mozilla.geckoview.MediaSession.Delegate
            public void onPlay(GeckoSession session2, MediaSession mediaSession) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(mediaSession, "mediaSession");
                tab.setActiveMediaSession(mediaSession);
                GhostGeckoRuntimeManager.INSTANCE.notifyMediaSessionActive(tab.getUrl(), tab.getNativeMediaDurationSec());
            }

            @Override // org.mozilla.geckoview.MediaSession.Delegate
            public void onPositionState(GeckoSession session2, MediaSession mediaSession, MediaSession.PositionState positionState) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(mediaSession, "mediaSession");
                Intrinsics.checkNotNullParameter(positionState, "positionState");
                double d = positionState.duration;
                if (Math.abs(d) > Double.MAX_VALUE || d <= 1.0d || d >= 86400.0d) {
                    return;
                }
                tab.setNativeMediaDurationSec((int) d);
            }

            @Override // org.mozilla.geckoview.MediaSession.Delegate
            public void onDeactivated(GeckoSession session2, MediaSession mediaSession) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(mediaSession, "mediaSession");
                if (tab.getActiveMediaSession() == mediaSession) {
                    tab.setActiveMediaSession(null);
                    tab.setNativeMediaDurationSec(0);
                }
            }
        });
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$configureGeckoSession$2, reason: invalid class name */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u00005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\rH\u0016J\u0018\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010H\u0016¨\u0006\u0011"}, d2 = {"com/gunes/tv/WebBrowserFragment$configureGeckoSession$2", "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;", "onPageStart", "", "session", "Lorg/mozilla/geckoview/GeckoSession;", ImagesContract.URL, "", "onProgressChange", "progress", "", "onPageStop", FirebaseAnalytics.Param.SUCCESS, "", "onSessionStateChange", "sessionState", "Lorg/mozilla/geckoview/GeckoSession$SessionState;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass2 implements GeckoSession.ProgressDelegate {
        final /* synthetic */ BrowserTab $tab;

        AnonymousClass2(BrowserTab browserTab) {
            this.$tab = browserTab;
        }

        @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
        public void onPageStart(GeckoSession session, final String url) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(url, "url");
            if (StringsKt.isBlank(url) || Intrinsics.areEqual(url, "about:blank") || StringsKt.startsWith(url, "gunestv://", true)) {
                return;
            }
            boolean zIsHomePage = WebBrowserFragment.INSTANCE.isHomePage(url);
            WebBrowserFragment.this.resetTabMediaState(this.$tab, url, true ^ Intrinsics.areEqual(WebBrowserFragment.this.normalizePageComparisonUrl(url), WebBrowserFragment.this.normalizePageComparisonUrl(this.$tab.getUrl())));
            this.$tab.setUrl(url);
            this.$tab.setPageLoading(!zIsHomePage);
            this.$tab.setHasLoadError(false);
            this.$tab.setPageNavReady(zIsHomePage);
            FragmentActivity activity = WebBrowserFragment.this.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
                final BrowserTab browserTab = this.$tab;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.AnonymousClass2.onPageStart$lambda$0(webBrowserFragment, browserTab, url);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPageStart$lambda$0(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, String str) {
            if (webBrowserFragment.isAdded()) {
                if (Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                    ProgressBar progressBar = webBrowserFragment.progressBar;
                    EditText editText = null;
                    if (progressBar == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                        progressBar = null;
                    }
                    progressBar.setVisibility(0);
                    ProgressBar progressBar2 = webBrowserFragment.progressBar;
                    if (progressBar2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                        progressBar2 = null;
                    }
                    progressBar2.setProgress(15);
                    webBrowserFragment.currentPageUrl = str;
                    EditText editText2 = webBrowserFragment.etUrl;
                    if (editText2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                        editText2 = null;
                    }
                    if (!editText2.hasFocus()) {
                        EditText editText3 = webBrowserFragment.etUrl;
                        if (editText3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                        } else {
                            editText = editText3;
                        }
                        editText.setText(webBrowserFragment.getDisplayUrl(str));
                    }
                    webBrowserFragment.updatePlayButtonState();
                }
                webBrowserFragment.renderTabs();
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
        public void onProgressChange(GeckoSession session, final int progress) {
            Intrinsics.checkNotNullParameter(session, "session");
            if (progress >= 100 && !this.$tab.getHasLoadError()) {
                this.$tab.setPageLoading(false);
            }
            FragmentActivity activity = WebBrowserFragment.this.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
                final BrowserTab browserTab = this.$tab;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.AnonymousClass2.onProgressChange$lambda$1(webBrowserFragment, browserTab, progress);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onProgressChange$lambda$1(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, int i) {
            if (webBrowserFragment.isAdded() && Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                ProgressBar progressBar = webBrowserFragment.progressBar;
                ProgressBar progressBar2 = null;
                if (progressBar == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                    progressBar = null;
                }
                progressBar.setProgress(i);
                if (i >= 100) {
                    ProgressBar progressBar3 = webBrowserFragment.progressBar;
                    if (progressBar3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                    } else {
                        progressBar2 = progressBar3;
                    }
                    progressBar2.setVisibility(8);
                    return;
                }
                ProgressBar progressBar4 = webBrowserFragment.progressBar;
                if (progressBar4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                } else {
                    progressBar2 = progressBar4;
                }
                progressBar2.setVisibility(0);
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
        public void onPageStop(GeckoSession session, final boolean success) {
            Intrinsics.checkNotNullParameter(session, "session");
            this.$tab.setPageLoading(false);
            if (!success && !WebBrowserFragment.INSTANCE.isHomePage(this.$tab.getUrl())) {
                this.$tab.setHasLoadError(true);
                this.$tab.setPageNavReady(false);
            } else if (!this.$tab.getHasLoadError()) {
                this.$tab.setPageNavReady(true);
            }
            FragmentActivity activity = WebBrowserFragment.this.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
                final BrowserTab browserTab = this.$tab;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.AnonymousClass2.onPageStop$lambda$2(webBrowserFragment, browserTab, success);
                    }
                });
            }
            if (WebBrowserFragment.this.getIsAutoDispatchMode() && !WebBrowserFragment.this.isAutoplayDispatched.get()) {
                WebBrowserFragment.this.triggerOnPageVideoScan(this.$tab);
            }
            if (WebBrowserFragment.INSTANCE.isHomePage(this.$tab.getUrl())) {
                return;
            }
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(WebBrowserFragment.this), Dispatchers.getIO(), null, new WebBrowserFragment$configureGeckoSession$2$onPageStop$2(this.$tab.getUrl(), WebBrowserFragment.this, this.$tab, null), 2, null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Code duplicated, block: B:30:0x0069  */
        public static final void onPageStop$lambda$2(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, boolean z) {
            CustomBottomNavBar bottomNavigation$app_release;
            if (webBrowserFragment.isAdded()) {
                if (Intrinsics.areEqual(browserTab, webBrowserFragment.getCurrentTab())) {
                    ProgressBar progressBar = webBrowserFragment.progressBar;
                    if (progressBar == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("progressBar");
                        progressBar = null;
                    }
                    progressBar.setVisibility(8);
                    webBrowserFragment.updateNavButtons();
                    webBrowserFragment.updatePlayButtonState();
                    if (!z && !WebBrowserFragment.INSTANCE.isHomePage(browserTab.getUrl())) {
                        FragmentActivity activity = webBrowserFragment.getActivity();
                        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                        if (mainActivity == null || (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) == null || !bottomNavigation$app_release.hasFocus()) {
                            if (browserTab.getGeckoView().hasFocus()) {
                                webBrowserFragment.focusTopBarSafe();
                            } else {
                                FragmentActivity activity2 = webBrowserFragment.getActivity();
                                if ((activity2 != null ? activity2.getCurrentFocus() : null) == null) {
                                    webBrowserFragment.focusTopBarSafe();
                                }
                            }
                        }
                    }
                }
                webBrowserFragment.renderTabs();
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
        public void onSessionStateChange(GeckoSession session, GeckoSession.SessionState sessionState) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(sessionState, "sessionState");
            this.$tab.setSavedSessionState(sessionState);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$configureGeckoSession$3, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u001a\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\b\u0010\b\u001a\u0004\u0018\u00010\tH\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u000b"}, d2 = {"com/gunes/tv/WebBrowserFragment$configureGeckoSession$3", "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;", "onCrash", "", "session", "Lorg/mozilla/geckoview/GeckoSession;", "onKill", "onTitleChange", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "onCloseRequest", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class C07363 implements GeckoSession.ContentDelegate {
        final /* synthetic */ BrowserTab $tab;

        C07363(BrowserTab browserTab) {
            this.$tab = browserTab;
        }

        @Override // org.mozilla.geckoview.GeckoSession.ContentDelegate
        public void onCrash(GeckoSession session) {
            Intrinsics.checkNotNullParameter(session, "session");
            Log.w(WebBrowserFragment.this.TAG, "💥 [GeckoBrowser] İçerik süreci çöktü (onCrash): " + this.$tab.getUrl());
            WebBrowserFragment.this.handleTabProcessTermination(this.$tab, "onCrash");
        }

        @Override // org.mozilla.geckoview.GeckoSession.ContentDelegate
        public void onKill(GeckoSession session) {
            Intrinsics.checkNotNullParameter(session, "session");
            Log.w(WebBrowserFragment.this.TAG, "⚠️ [GeckoBrowser] İçerik süreci sistem tarafından kapatıldı (onKill): " + this.$tab.getUrl());
            WebBrowserFragment.this.handleTabProcessTermination(this.$tab, "onKill");
        }

        @Override // org.mozilla.geckoview.GeckoSession.ContentDelegate
        public void onTitleChange(GeckoSession session, String title) {
            Intrinsics.checkNotNullParameter(session, "session");
            String str = title;
            if (str == null || StringsKt.isBlank(str) || Intrinsics.areEqual(title, "about:blank")) {
                return;
            }
            this.$tab.setTitle(title);
            if (!WebBrowserFragment.this.isIncognitoMode && !WebBrowserFragment.this.getIsAutoDispatchMode() && !WebBrowserFragment.INSTANCE.isHomePage(this.$tab.getUrl())) {
                BrowserHistoryManager browserHistoryManager = WebBrowserFragment.this.historyManager;
                if (browserHistoryManager == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("historyManager");
                    browserHistoryManager = null;
                }
                browserHistoryManager.updateTitle(this.$tab.getUrl(), title);
            }
            FragmentActivity activity = WebBrowserFragment.this.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$3$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.C07363.onTitleChange$lambda$0(webBrowserFragment);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onTitleChange$lambda$0(WebBrowserFragment webBrowserFragment) {
            if (webBrowserFragment.isAdded()) {
                webBrowserFragment.renderTabs();
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.ContentDelegate
        public void onCloseRequest(GeckoSession session) {
            Intrinsics.checkNotNullParameter(session, "session");
            FragmentActivity activity = WebBrowserFragment.this.getActivity();
            if (activity != null) {
                final WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
                final BrowserTab browserTab = this.$tab;
                activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$configureGeckoSession$3$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() throws Throwable {
                        WebBrowserFragment.C07363.onCloseRequest$lambda$1(webBrowserFragment, browserTab);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onCloseRequest$lambda$1(WebBrowserFragment webBrowserFragment, BrowserTab browserTab) throws Throwable {
            int iIndexOf = webBrowserFragment.tabs.indexOf(browserTab);
            if (iIndexOf >= 0) {
                webBrowserFragment.closeTab(iIndexOf);
            }
        }
    }

    private final void setupListeners() {
        ImageButton imageButton = this.btnBack;
        Button button = null;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBack");
            imageButton = null;
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda80
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.setupListeners$lambda$0(this.f$0, view);
            }
        });
        ImageButton imageButton2 = this.btnForward;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnForward");
            imageButton2 = null;
        }
        imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda92
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.setupListeners$lambda$1(this.f$0, view);
            }
        });
        ImageButton imageButton3 = this.btnRefresh;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRefresh");
            imageButton3 = null;
        }
        imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda99
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.setupListeners$lambda$2(this.f$0, view);
            }
        });
        ImageButton imageButton4 = this.btnHome;
        if (imageButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnHome");
            imageButton4 = null;
        }
        imageButton4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda100
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.loadUrlOrSearch(WebBrowserFragment.DEFAULT_HOME_URL);
            }
        });
        ImageButton imageButton5 = this.btnGo;
        if (imageButton5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnGo");
            imageButton5 = null;
        }
        imageButton5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda101
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.setupListeners$lambda$4(this.f$0, view);
            }
        });
        ImageButton imageButton6 = this.btnClearUrl;
        if (imageButton6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnClearUrl");
            imageButton6 = null;
        }
        imageButton6.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda102
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.setupListeners$lambda$5(this.f$0, view);
            }
        });
        EditText editText = this.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        editText.addTextChangedListener(new TextWatcher() { // from class: com.gunes.tv.WebBrowserFragment$setupListeners$$inlined$addTextChangedListener$default$1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence text, int start, int count, int after) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence text, int start, int before, int count) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
                ImageButton imageButton7 = this.this$0.btnClearUrl;
                if (imageButton7 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnClearUrl");
                    imageButton7 = null;
                }
                Editable editable = s;
                imageButton7.setVisibility((editable == null || StringsKt.isBlank(editable)) ? 8 : 0);
            }
        });
        EditText editText2 = this.etUrl;
        if (editText2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText2 = null;
        }
        editText2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda103
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.setupListeners$lambda$7(this.f$0, view);
            }
        });
        EditText editText3 = this.etUrl;
        if (editText3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText3 = null;
        }
        editText3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda104
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                WebBrowserFragment.setupListeners$lambda$8(this.f$0, view, z);
            }
        });
        Button button2 = this.btnAddShortcutChip;
        if (button2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddShortcutChip");
            button2 = null;
        }
        button2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda105
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                WebBrowserFragment.setupListeners$lambda$9(this.f$0, view, z);
            }
        });
        EditText editText4 = this.etUrl;
        if (editText4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText4 = null;
        }
        editText4.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda106
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return WebBrowserFragment.setupListeners$lambda$10(this.f$0, textView, i, keyEvent);
            }
        });
        ImageButton imageButton7 = this.btnBookmark;
        if (imageButton7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
            imageButton7 = null;
        }
        imageButton7.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda81
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.handleBookmarkToggle();
            }
        });
        ImageButton imageButton8 = this.btnBrowserFullscreen;
        if (imageButton8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserFullscreen");
            imageButton8 = null;
        }
        imageButton8.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda82
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.setupListeners$lambda$12(this.f$0, view);
            }
        });
        ImageButton imageButton9 = this.btnExitFullscreen;
        if (imageButton9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnExitFullscreen");
            imageButton9 = null;
        }
        imageButton9.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda83
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.toggleFullScreenWebMode(false);
            }
        });
        ImageButton imageButton10 = this.btnBookmarksList;
        if (imageButton10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBookmarksList");
            imageButton10 = null;
        }
        imageButton10.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda84
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showBookmarksDialog();
            }
        });
        ImageButton imageButton11 = this.btnHistory;
        if (imageButton11 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnHistory");
            imageButton11 = null;
        }
        imageButton11.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda86
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showHistoryDialog();
            }
        });
        ImageButton imageButton12 = this.btnDesktopToggle;
        if (imageButton12 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnDesktopToggle");
            imageButton12 = null;
        }
        imageButton12.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda87
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.toggleDesktopMode();
            }
        });
        ImageButton imageButton13 = this.btnAdBlock;
        if (imageButton13 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
            imageButton13 = null;
        }
        imageButton13.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda88
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showAdBlockDialog();
            }
        });
        ImageButton imageButton14 = this.btnAdBlock;
        if (imageButton14 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
            imageButton14 = null;
        }
        imageButton14.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda89
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return WebBrowserFragment.setupListeners$lambda$18(this.f$0, view);
            }
        });
        ImageButton imageButton15 = this.btnIncognito;
        if (imageButton15 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnIncognito");
            imageButton15 = null;
        }
        imageButton15.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda90
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.toggleIncognitoMode();
            }
        });
        ImageButton imageButton16 = this.btnAddBrowserTab;
        if (imageButton16 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddBrowserTab");
            imageButton16 = null;
        }
        imageButton16.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda91
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.setupListeners$lambda$20(this.f$0, view);
            }
        });
        View view = this.btnBrowserMouse;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
            view = null;
        }
        view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda93
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                WebBrowserFragment.toggleMouseMode$app_release$default(this.f$0, null, 1, null);
            }
        });
        Button button3 = this.btnAddShortcutChip;
        if (button3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddShortcutChip");
            button3 = null;
        }
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda94
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.showAddOrEditShortcutDialog(null);
            }
        });
        View view2 = this.btnPlayInPlayer;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
            view2 = null;
        }
        view2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda95
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                this.f$0.handlePlayInPlayerClick();
            }
        });
        View view3 = this.btnPlayInPlayer;
        if (view3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
            view3 = null;
        }
        view3.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda97
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view4) {
                return WebBrowserFragment.setupListeners$lambda$24(this.f$0, view4);
            }
        });
        setupDraggablePlayButton();
        Button button4 = this.btnCancelExtract;
        if (button4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnCancelExtract");
        } else {
            button = button4;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda98
            @Override // android.view.View.OnClickListener
            public final void onClick(View view4) {
                this.f$0.cancelExtraction();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$0(WebBrowserFragment webBrowserFragment, View view) throws Throwable {
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        if (currentTab != null && currentTab.getCanGoBack()) {
            currentTab.getSession().goBack();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$1(WebBrowserFragment webBrowserFragment, View view) throws Throwable {
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        if (currentTab != null && currentTab.getCanGoForward()) {
            currentTab.getSession().goForward();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$2(WebBrowserFragment webBrowserFragment, View view) throws Throwable {
        GeckoSession session;
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        if (currentTab == null || (session = currentTab.getSession()) == null) {
            return;
        }
        session.reload();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$4(WebBrowserFragment webBrowserFragment, View view) {
        EditText editText = webBrowserFragment.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        webBrowserFragment.loadUrlOrSearch(editText.getText().toString());
        webBrowserFragment.exitUrlEditMode(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$5(WebBrowserFragment webBrowserFragment, View view) {
        ImageButton imageButton = webBrowserFragment.btnClearUrl;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnClearUrl");
            imageButton = null;
        }
        imageButton.setVisibility(8);
        webBrowserFragment.enterUrlEditMode(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$7(WebBrowserFragment webBrowserFragment, View view) {
        if (!webBrowserFragment.isTvBrowserMode() || webBrowserFragment.isUrlEditModeActive) {
            return;
        }
        webBrowserFragment.enterUrlEditMode(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$8(WebBrowserFragment webBrowserFragment, View view, boolean z) {
        View view2 = webBrowserFragment.layoutUrlBarContainer;
        if (view2 != null) {
            view2.setSelected(z);
        }
        if (!z) {
            webBrowserFragment.exitUrlEditMode(true);
            return;
        }
        if (!webBrowserFragment.isTvBrowserMode() || webBrowserFragment.isUrlEditModeActive) {
            return;
        }
        EditText editText = webBrowserFragment.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        editText.setCursorVisible(false);
        webBrowserFragment.hideKeyboard();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$9(WebBrowserFragment webBrowserFragment, View view, boolean z) {
        Button button = webBrowserFragment.btnAddShortcutChip;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddShortcutChip");
            button = null;
        }
        button.setTextColor(Color.parseColor(z ? "#00E5FF" : "#FFA733"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupListeners$lambda$10(WebBrowserFragment webBrowserFragment, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 2 && (keyEvent == null || keyEvent.getKeyCode() != 66 || keyEvent.getAction() != 0)) {
            return false;
        }
        EditText editText = webBrowserFragment.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        webBrowserFragment.loadUrlOrSearch(editText.getText().toString());
        webBrowserFragment.exitUrlEditMode(true);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$12(WebBrowserFragment webBrowserFragment, View view) {
        webBrowserFragment.toggleFullScreenWebMode(!webBrowserFragment.isFullScreenWebMode);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupListeners$lambda$18(final WebBrowserFragment webBrowserFragment, View view) {
        Context context = webBrowserFragment.getContext();
        if (context == null) {
            return true;
        }
        StealthProbeDialog.INSTANCE.show(context, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return WebBrowserFragment.setupListeners$lambda$18$0$0(this.f$0, (String) obj);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupListeners$lambda$18$0$0(WebBrowserFragment webBrowserFragment, String targetUrl) {
        Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
        webBrowserFragment.loadUrlOrSearch(targetUrl);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$20(WebBrowserFragment webBrowserFragment, View view) {
        createNewTab$default(webBrowserFragment, DEFAULT_HOME_URL, true, false, null, 12, null);
        EditText editText = webBrowserFragment.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        editText.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupListeners$lambda$24(WebBrowserFragment webBrowserFragment, View view) {
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        String title = currentTab != null ? currentTab.getTitle() : null;
        if (title == null) {
            title = "";
        }
        String str = title;
        if (StringsKt.isBlank(str)) {
            str = "Web Video";
        }
        webBrowserFragment.showVideoPickerDialog(str);
        return true;
    }

    private final void setupBackPressHandler() {
        OnBackPressedCallback onBackPressedCallback = new OnBackPressedCallback() { // from class: com.gunes.tv.WebBrowserFragment$setupBackPressHandler$callback$1
            {
                super(true);
            }

            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() throws Throwable {
                FragmentActivity activity = this.this$0.getActivity();
                FrameLayout frameLayout = null;
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null && (mainActivity.getDrawerLayout$app_release().isDrawerOpen(8388611) || mainActivity.getDrawerLayout$app_release().isDrawerVisible(8388611))) {
                    MainActivityDrawerKt.closeDrawer(mainActivity);
                    return;
                }
                if (this.this$0.isHidden() || !this.this$0.isVisible() || !this.this$0.isResumed()) {
                    setEnabled(false);
                    this.this$0.requireActivity().getOnBackPressedDispatcher().onBackPressed();
                    setEnabled(true);
                    return;
                }
                FragmentActivity activity2 = this.this$0.getActivity();
                MainActivity mainActivity2 = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
                Fragment activeMainFragment$app_release = mainActivity2 != null ? mainActivity2.getActiveMainFragment$app_release() : null;
                if (activeMainFragment$app_release != null && activeMainFragment$app_release != this.this$0) {
                    setEnabled(false);
                    this.this$0.requireActivity().getOnBackPressedDispatcher().onBackPressed();
                    setEnabled(true);
                    return;
                }
                if (this.this$0.getIsAutoDispatchMode()) {
                    this.this$0.showCancelAutoDispatchDialog();
                    return;
                }
                if (this.this$0.isFullScreenWebMode) {
                    this.this$0.toggleFullScreenWebMode(false);
                    return;
                }
                if (!this.this$0.getIsMouseModeActive()) {
                    FrameLayout frameLayout2 = this.this$0.layoutExtractingOverlay;
                    if (frameLayout2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
                    } else {
                        frameLayout = frameLayout2;
                    }
                    if (frameLayout.getVisibility() == 0 || this.this$0.isPlayerTriggerInProgress) {
                        this.this$0.cancelExtraction();
                        return;
                    }
                    WebBrowserFragment.BrowserTab currentTab = this.this$0.getCurrentTab();
                    if (currentTab == null || !currentTab.getCanGoBack()) {
                        if (this.this$0.tabs.size() > 1) {
                            WebBrowserFragment webBrowserFragment = this.this$0;
                            webBrowserFragment.closeTab(webBrowserFragment.activeTabIndex);
                            return;
                        } else {
                            setEnabled(false);
                            this.this$0.requireActivity().getOnBackPressedDispatcher().onBackPressed();
                            setEnabled(true);
                            return;
                        }
                    }
                    currentTab.getSession().goBack();
                    return;
                }
                this.this$0.toggleMouseMode$app_release(false);
            }
        };
        this.browserBackCallback = onBackPressedCallback;
        OnBackPressedDispatcher onBackPressedDispatcher = requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, onBackPressedCallback);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCancelAutoDispatchDialog() {
        Context context;
        if (isAdded() && this.isAutoDispatchMode && (context = getContext()) != null) {
            AlertDialog alertDialog = this.cancelAutoDispatchDialog;
            if (alertDialog == null || !alertDialog.isShowing()) {
                AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setTitle(R.string.ui_browser_cancel_search_title).setMessage(R.string.ui_browser_cancel_search_message).setPositiveButton(R.string.ui_browser_cancel_search_confirm, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda31
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        this.f$0.cancelAutoDispatchAndExit();
                    }
                }).setNegativeButton(R.string.ui_browser_cancel_search_wait, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda32
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        dialogInterface.dismiss();
                    }
                }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda33
                    @Override // android.content.DialogInterface.OnDismissListener
                    public final void onDismiss(DialogInterface dialogInterface) {
                        this.f$0.cancelAutoDispatchDialog = null;
                    }
                }).create();
                Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
                this.cancelAutoDispatchDialog = alertDialogCreate;
                alertDialogCreate.show();
                Button button = alertDialogCreate.getButton(-1);
                if (button != null) {
                    button.requestFocus();
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelAutoDispatchAndExit() {
        Log.d(this.TAG, "⏹️ [AutoDispatch] Kullanıcı isteğiyle link yakalama iptal edildi, listeye dönülüyor");
        AlertDialog alertDialog = this.cancelAutoDispatchDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        this.cancelAutoDispatchDialog = null;
        stopAndPauseAllWebPlayback();
        Function0<Unit> function0 = this.onAutoDispatchCanceled;
        getParentFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
        if (function0 != null) {
            function0.invoke();
        }
    }

    public final void loadUrlOrSearch(String input) {
        String strNormalizeHomeUrlIfNeeded;
        Intrinsics.checkNotNullParameter(input, "input");
        String string = StringsKt.trim((CharSequence) input).toString();
        String str = string;
        if (StringsKt.isBlank(str)) {
            return;
        }
        if (StealthProbeDialog.INSTANCE.isStealthProbeCommand(string)) {
            Context context = getContext();
            if (context != null) {
                StealthProbeDialog.INSTANCE.show(context, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda29
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return WebBrowserFragment.loadUrlOrSearch$lambda$0$0(this.f$0, (String) obj);
                    }
                });
                return;
            }
            return;
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null) {
            return;
        }
        if (!StringsKt.equals(string, "home", true) && !StringsKt.equals(string, "gunes", true) && !StringsKt.equals(string, "gunestv://home", true) && !StringsKt.equals(string, "about:home", true)) {
            Companion companion = INSTANCE;
            if (!companion.isHomePage(string)) {
                if (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true) || StringsKt.startsWith(string, "resource://", true) || StringsKt.startsWith(string, "file://", true)) {
                    strNormalizeHomeUrlIfNeeded = companion.normalizeHomeUrlIfNeeded(string);
                } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) " ", false, 2, (Object) null)) {
                    strNormalizeHomeUrlIfNeeded = "https://" + string;
                } else {
                    strNormalizeHomeUrlIfNeeded = "https://www.google.com/search?q=" + Uri.encode(string);
                }
                String str2 = strNormalizeHomeUrlIfNeeded;
                this.currentPageUrl = str2;
                loadUrlInTab$default(this, currentTab, str2, null, 4, null);
                renderTabs();
                if (companion.isHomePage(str2) || companion.isGoogleSearchUrl(str2)) {
                    return;
                }
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07422(str2, this, null), 2, null);
                return;
            }
        }
        this.currentPageUrl = DEFAULT_HOME_URL;
        loadUrlInTab$default(this, currentTab, DEFAULT_HOME_URL, null, 4, null);
        renderTabs();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit loadUrlOrSearch$lambda$0$0(WebBrowserFragment webBrowserFragment, String targetUrl) {
        Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
        webBrowserFragment.loadUrlOrSearch(targetUrl);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$loadUrlOrSearch$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$loadUrlOrSearch$2", f = "WebBrowserFragment.kt", i = {1}, l = {2760, 2762}, m = "invokeSuspend", n = {"manifest"}, s = {"L$0"}, v = 1)
    static final class C07422 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $url;
        Object L$0;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07422(String str, WebBrowserFragment webBrowserFragment, Continuation<? super C07422> continuation) {
            super(2, continuation);
            this.$url = str;
            this.this$0 = webBrowserFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07422(this.$url, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07422) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0058, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WebBrowserFragment.C07422.AnonymousClass1(r6.this$0, r7, null), r6) == r0) goto L17;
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
                com.gunes.tv.MHubEngine$MHubAddonManifest r0 = (com.gunes.tv.MHubEngine.MHubAddonManifest) r0
                kotlin.ResultKt.throwOnFailure(r7)
                goto L5b
            L16:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1e:
                kotlin.ResultKt.throwOnFailure(r7)
                goto L35
            L22:
                kotlin.ResultKt.throwOnFailure(r7)
                com.gunes.tv.MHubEngine r7 = com.gunes.tv.MHubEngine.INSTANCE
                java.lang.String r1 = r6.$url
                r4 = r6
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                r6.label = r3
                java.lang.Object r7 = r7.detectMHubSupport(r1, r4)
                if (r7 != r0) goto L35
                goto L5a
            L35:
                com.gunes.tv.MHubEngine$MHubAddonManifest r7 = (com.gunes.tv.MHubEngine.MHubAddonManifest) r7
                if (r7 == 0) goto L5b
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.WebBrowserFragment$loadUrlOrSearch$2$1 r3 = new com.gunes.tv.WebBrowserFragment$loadUrlOrSearch$2$1
                com.gunes.tv.WebBrowserFragment r4 = r6.this$0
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
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment.C07422.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$loadUrlOrSearch$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$loadUrlOrSearch$2$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ MHubEngine.MHubAddonManifest $manifest;
            int label;
            final /* synthetic */ WebBrowserFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(WebBrowserFragment webBrowserFragment, MHubEngine.MHubAddonManifest mHubAddonManifest, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = webBrowserFragment;
                this.$manifest = mHubAddonManifest;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, this.$manifest, continuation);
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
                if (this.this$0.isAdded()) {
                    this.this$0.showMHubAddDialog(this.$manifest);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateNavButtons() {
        BrowserTab currentTab = getCurrentTab();
        ImageButton imageButton = this.btnBack;
        ImageButton imageButton2 = null;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBack");
            imageButton = null;
        }
        float f = 0.4f;
        imageButton.setAlpha((currentTab == null || !currentTab.getCanGoBack()) ? 0.4f : 1.0f);
        ImageButton imageButton3 = this.btnForward;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnForward");
        } else {
            imageButton2 = imageButton3;
        }
        if (currentTab != null && currentTab.getCanGoForward()) {
            f = 1.0f;
        }
        imageButton2.setAlpha(f);
    }

    private final void updateDesktopButtonState(boolean isDesktop) {
        ImageButton imageButton = this.btnDesktopToggle;
        if (imageButton == null) {
            return;
        }
        ImageButton imageButton2 = null;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnDesktopToggle");
            imageButton = null;
        }
        imageButton.setImageResource(isDesktop ? R.drawable.ic_mobile_mode : R.drawable.ic_desktop_mode);
        ImageButton imageButton3 = this.btnDesktopToggle;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnDesktopToggle");
        } else {
            imageButton2 = imageButton3;
        }
        imageButton2.setContentDescription(getString(isDesktop ? R.string.ui_browser_mobile_view : R.string.ui_browser_desktop_view));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleDesktopMode() {
        String lightweightYouTubeUrl;
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null) {
            return;
        }
        if (isYouTubeWebUrl(currentTab.getUrl())) {
            currentTab.setManualDesktopOverrideForYouTube(!currentTab.getManualDesktopOverrideForYouTube());
            currentTab.setDesktopMode(currentTab.getManualDesktopOverrideForYouTube());
            if (currentTab.getManualDesktopOverrideForYouTube()) {
                lightweightYouTubeUrl = StringsKt.replace(currentTab.getUrl(), "https://m.youtube.com", "https://www.youtube.com", true);
            } else {
                lightweightYouTubeUrl = toLightweightYouTubeUrl(currentTab.getUrl());
            }
            updateDesktopButtonState(currentTab.isDesktopMode());
            Toast.makeText(requireContext(), currentTab.getManualDesktopOverrideForYouTube() ? R.string.ui_browser_yt_desktop_mode : R.string.ui_browser_yt_mobile_mode, 0).show();
            loadUrlInTab$default(this, currentTab, lightweightYouTubeUrl, null, 4, null);
            return;
        }
        currentTab.setDesktopMode(true ^ currentTab.isDesktopMode());
        updateDesktopButtonState(currentTab.isDesktopMode());
        Toast.makeText(requireContext(), getString(currentTab.isDesktopMode() ? R.string.ui_browser_desktop_mode_on : R.string.ui_browser_desktop_mode_off), 0).show();
        String url = currentTab.getUrl();
        if (StringsKt.isBlank(url)) {
            url = DEFAULT_HOME_URL;
        }
        loadUrlInTab$default(this, currentTab, url, null, 4, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleBookmarkToggle() {
        BrowserTab currentTab = getCurrentTab();
        BrowserBookmarkManager browserBookmarkManager = null;
        String url = currentTab != null ? currentTab.getUrl() : null;
        if (url == null) {
            url = "";
        }
        BrowserTab currentTab2 = getCurrentTab();
        String title = currentTab2 != null ? currentTab2.getTitle() : null;
        String str = title != null ? title : "";
        if (StringsKt.isBlank(str)) {
            str = url;
        }
        String str2 = str;
        if (StringsKt.isBlank(url) || Intrinsics.areEqual(url, "about:blank") || INSTANCE.isHomePage(url)) {
            return;
        }
        BrowserBookmarkManager browserBookmarkManager2 = this.bookmarkManager;
        if (browserBookmarkManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bookmarkManager");
            browserBookmarkManager2 = null;
        }
        if (browserBookmarkManager2.isBookmarked(url)) {
            BrowserBookmarkManager browserBookmarkManager3 = this.bookmarkManager;
            if (browserBookmarkManager3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("bookmarkManager");
            } else {
                browserBookmarkManager = browserBookmarkManager3;
            }
            browserBookmarkManager.removeBookmark(url);
            Toast.makeText(requireContext(), getString(R.string.ui_browser_bookmark_removed), 0).show();
        } else {
            BrowserBookmarkManager browserBookmarkManager4 = this.bookmarkManager;
            if (browserBookmarkManager4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("bookmarkManager");
            } else {
                browserBookmarkManager = browserBookmarkManager4;
            }
            browserBookmarkManager.addBookmark(url, str2);
            Toast.makeText(requireContext(), getString(R.string.ui_browser_bookmark_added), 0).show();
        }
        updateBookmarkIcon(url);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateBookmarkIcon(String url) {
        if (!isAdded() || getView() == null) {
            return;
        }
        if (url == null) {
            url = "";
        }
        ImageButton imageButton = null;
        if (!StringsKt.isBlank(url) && !Intrinsics.areEqual(url, "about:blank")) {
            BrowserBookmarkManager browserBookmarkManager = this.bookmarkManager;
            if (browserBookmarkManager == null) {
                Intrinsics.throwUninitializedPropertyAccessException("bookmarkManager");
                browserBookmarkManager = null;
            }
            if (browserBookmarkManager.isBookmarked(url)) {
                ImageButton imageButton2 = this.btnBookmark;
                if (imageButton2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
                    imageButton2 = null;
                }
                imageButton2.setImageResource(R.drawable.ic_star_filled);
                ImageButton imageButton3 = this.btnBookmark;
                if (imageButton3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
                } else {
                    imageButton = imageButton3;
                }
                imageButton.setColorFilter(Color.parseColor("#FFD700"));
                return;
            }
        }
        ImageButton imageButton4 = this.btnBookmark;
        if (imageButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
            imageButton4 = null;
        }
        imageButton4.setImageResource(R.drawable.ic_star_outline);
        ImageButton imageButton5 = this.btnBookmark;
        if (imageButton5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
        } else {
            imageButton = imageButton5;
        }
        imageButton.clearColorFilter();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showBookmarksDialog() {
        Context context = getContext();
        if (context == null) {
            return;
        }
        BrowserBookmarkManager browserBookmarkManager = null;
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_browser_bookmarks, (ViewGroup) null);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        final TextView textView = (TextView) viewInflate.findViewById(R.id.tvEmptyBookmarks);
        final RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.rvBookmarks);
        ((ImageButton) viewInflate.findViewById(R.id.btnCloseBookmarks)).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda44
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        BrowserBookmarkManager browserBookmarkManager2 = this.bookmarkManager;
        if (browserBookmarkManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bookmarkManager");
        } else {
            browserBookmarkManager = browserBookmarkManager2;
        }
        final List mutableList = CollectionsKt.toMutableList((Collection) browserBookmarkManager.getAllBookmarks());
        textView.setVisibility(mutableList.isEmpty() ? 0 : 8);
        recyclerView.setVisibility(mutableList.isEmpty() ? 8 : 0);
        recyclerView.setLayoutManager(new LinearLayoutManager(context));
        recyclerView.setDescendantFocusability(262144);
        recyclerView.setAdapter(new BrowserBookmarksAdapter(mutableList, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda45
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return WebBrowserFragment.showBookmarksDialog$lambda$1(alertDialogCreate, this, (BrowserBookmarkManager.BookmarkItem) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda46
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return WebBrowserFragment.showBookmarksDialog$lambda$2(mutableList, this, recyclerView, textView, (BrowserBookmarkManager.BookmarkItem) obj, ((Integer) obj2).intValue());
            }
        }));
        alertDialogCreate.show();
        if (mutableList.isEmpty()) {
            return;
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                WebBrowserFragment.showBookmarksDialog$lambda$3(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showBookmarksDialog$lambda$1(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment, BrowserBookmarkManager.BookmarkItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        alertDialog.dismiss();
        webBrowserFragment.loadUrlOrSearch(item.getUrl());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showBookmarksDialog$lambda$2(List list, WebBrowserFragment webBrowserFragment, RecyclerView recyclerView, TextView textView, BrowserBookmarkManager.BookmarkItem item, int i) {
        Intrinsics.checkNotNullParameter(item, "item");
        if (i < 0 || i >= list.size()) {
            return Unit.INSTANCE;
        }
        BrowserBookmarkManager browserBookmarkManager = webBrowserFragment.bookmarkManager;
        if (browserBookmarkManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bookmarkManager");
            browserBookmarkManager = null;
        }
        browserBookmarkManager.removeBookmark(item.getUrl());
        list.remove(i);
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        if (adapter != null) {
            adapter.notifyItemRemoved(i);
        }
        if (list.isEmpty()) {
            textView.setVisibility(0);
            recyclerView.setVisibility(8);
        }
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        webBrowserFragment.updateBookmarkIcon(currentTab != null ? currentTab.getUrl() : null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBookmarksDialog$lambda$3(RecyclerView recyclerView) {
        View view;
        View viewFindViewById;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null || (viewFindViewById = view.findViewById(R.id.layoutBookmarkItemContent)) == null) {
            return;
        }
        viewFindViewById.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showHistoryDialog() {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        BrowserHistoryManager browserHistoryManager = null;
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_browser_history, (ViewGroup) null);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        final TextView textView = (TextView) viewInflate.findViewById(R.id.tvEmptyHistory);
        final RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.rvHistory);
        final Button button = (Button) viewInflate.findViewById(R.id.btnClearHistory);
        ((ImageButton) viewInflate.findViewById(R.id.btnCloseHistory)).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda62
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        BrowserHistoryManager browserHistoryManager2 = this.historyManager;
        if (browserHistoryManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("historyManager");
        } else {
            browserHistoryManager = browserHistoryManager2;
        }
        final List mutableList = CollectionsKt.toMutableList((Collection) browserHistoryManager.getAllHistory());
        textView.setVisibility(mutableList.isEmpty() ? 0 : 8);
        recyclerView.setVisibility(mutableList.isEmpty() ? 8 : 0);
        button.setVisibility(mutableList.isEmpty() ? 8 : 0);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda64
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showHistoryDialog$lambda$1(context, this, mutableList, recyclerView, textView, button, view);
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(context));
        recyclerView.setDescendantFocusability(262144);
        recyclerView.setAdapter(new BrowserHistoryAdapter(mutableList, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda65
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return WebBrowserFragment.showHistoryDialog$lambda$2(alertDialogCreate, this, (BrowserHistoryManager.BrowserHistoryItem) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda66
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return WebBrowserFragment.showHistoryDialog$lambda$3(mutableList, this, recyclerView, textView, button, (BrowserHistoryManager.BrowserHistoryItem) obj, ((Integer) obj2).intValue());
            }
        }));
        alertDialogCreate.show();
        if (mutableList.isEmpty()) {
            return;
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda67
            @Override // java.lang.Runnable
            public final void run() {
                WebBrowserFragment.showHistoryDialog$lambda$4(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHistoryDialog$lambda$1(Context context, final WebBrowserFragment webBrowserFragment, final List list, final RecyclerView recyclerView, final TextView textView, final Button button, View view) {
        new AlertDialog.Builder(context).setTitle(R.string.ui_browser_history_clear_title).setMessage(R.string.ui_browser_history_clear_message).setPositiveButton(R.string.ui_browser_history_clear_confirm, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda53
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WebBrowserFragment.showHistoryDialog$lambda$1$0(this.f$0, list, recyclerView, textView, button, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHistoryDialog$lambda$1$0(WebBrowserFragment webBrowserFragment, List list, RecyclerView recyclerView, TextView textView, Button button, DialogInterface dialogInterface, int i) {
        BrowserHistoryManager browserHistoryManager = webBrowserFragment.historyManager;
        if (browserHistoryManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("historyManager");
            browserHistoryManager = null;
        }
        browserHistoryManager.clearAll();
        list.clear();
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        if (adapter != null) {
            adapter.notifyDataSetChanged();
        }
        textView.setVisibility(0);
        recyclerView.setVisibility(8);
        button.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showHistoryDialog$lambda$2(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment, BrowserHistoryManager.BrowserHistoryItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        alertDialog.dismiss();
        webBrowserFragment.loadUrlOrSearch(item.getUrl());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showHistoryDialog$lambda$3(List list, WebBrowserFragment webBrowserFragment, RecyclerView recyclerView, TextView textView, Button button, BrowserHistoryManager.BrowserHistoryItem item, int i) {
        Intrinsics.checkNotNullParameter(item, "item");
        if (i < 0 || i >= list.size()) {
            return Unit.INSTANCE;
        }
        BrowserHistoryManager browserHistoryManager = webBrowserFragment.historyManager;
        if (browserHistoryManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("historyManager");
            browserHistoryManager = null;
        }
        browserHistoryManager.deleteItem(item.getId());
        list.remove(i);
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        if (adapter != null) {
            adapter.notifyItemRemoved(i);
        }
        if (list.isEmpty()) {
            textView.setVisibility(0);
            recyclerView.setVisibility(8);
            button.setVisibility(8);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHistoryDialog$lambda$4(RecyclerView recyclerView) {
        View view;
        View viewFindViewById;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null || (viewFindViewById = view.findViewById(R.id.layoutHistoryItemContent)) == null) {
            return;
        }
        viewFindViewById.requestFocus();
    }

    private final void renderShortcutChips() {
        if (this.layoutShortcutChips == null) {
            return;
        }
        Button button = this.btnAddShortcutChip;
        Button button2 = null;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddShortcutChip");
            button = null;
        }
        ViewParent parent = button.getParent();
        ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
        if (viewGroup != null) {
            Button button3 = this.btnAddShortcutChip;
            if (button3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnAddShortcutChip");
                button3 = null;
            }
            viewGroup.removeView(button3);
        }
        LinearLayout linearLayout = this.layoutShortcutChips;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        BrowserShortcutsManager browserShortcutsManager = this.shortcutsManager;
        if (browserShortcutsManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("shortcutsManager");
            browserShortcutsManager = null;
        }
        List<BrowserShortcutsManager.ShortcutItem> allShortcuts = browserShortcutsManager.getAllShortcuts();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(requireContext());
        for (final BrowserShortcutsManager.ShortcutItem shortcutItem : allShortcuts) {
            int i = R.layout.item_browser_shortcut_chip;
            LinearLayout linearLayout2 = this.layoutShortcutChips;
            if (linearLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                linearLayout2 = null;
            }
            View viewInflate = layoutInflaterFrom.inflate(i, (ViewGroup) linearLayout2, false);
            Intrinsics.checkNotNull(viewInflate, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView = (TextView) viewInflate;
            textView.setText(shortcutItem.getTitle());
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WebBrowserFragment.renderShortcutChips$lambda$0(this.f$0, shortcutItem, view);
                }
            });
            textView.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda15
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return WebBrowserFragment.renderShortcutChips$lambda$1(this.f$0, shortcutItem, view);
                }
            });
            LinearLayout linearLayout3 = this.layoutShortcutChips;
            if (linearLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                linearLayout3 = null;
            }
            linearLayout3.addView(textView);
        }
        LinearLayout linearLayout4 = this.layoutShortcutChips;
        if (linearLayout4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
            linearLayout4 = null;
        }
        Button button4 = this.btnAddShortcutChip;
        if (button4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddShortcutChip");
        } else {
            button2 = button4;
        }
        linearLayout4.addView(button2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderShortcutChips$lambda$0(WebBrowserFragment webBrowserFragment, BrowserShortcutsManager.ShortcutItem shortcutItem, View view) {
        webBrowserFragment.loadUrlOrSearch(shortcutItem.getUrl());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean renderShortcutChips$lambda$1(WebBrowserFragment webBrowserFragment, BrowserShortcutsManager.ShortcutItem shortcutItem, View view) {
        webBrowserFragment.showShortcutActionDialog(shortcutItem);
        return true;
    }

    private final void showShortcutActionDialog(final BrowserShortcutsManager.ShortcutItem item) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        new AlertDialog.Builder(context).setTitle(item.getTitle()).setItems(new String[]{getString(R.string.ui_browser_shortcut_edit), getString(R.string.ui_browser_shortcut_delete)}, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda27
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WebBrowserFragment.showShortcutActionDialog$lambda$0(this.f$0, item, context, dialogInterface, i);
            }
        }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showShortcutActionDialog$lambda$0(final WebBrowserFragment webBrowserFragment, final BrowserShortcutsManager.ShortcutItem shortcutItem, final Context context, DialogInterface dialogInterface, int i) {
        if (i == 0) {
            webBrowserFragment.showAddOrEditShortcutDialog(shortcutItem);
        } else {
            if (i != 1) {
                return;
            }
            new AlertDialog.Builder(context).setTitle(shortcutItem.getTitle()).setMessage(webBrowserFragment.getString(R.string.ui_browser_shortcut_delete_confirm)).setPositiveButton(webBrowserFragment.getString(R.string.ui_browser_shortcut_delete), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda20
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface2, int i2) {
                    WebBrowserFragment.showShortcutActionDialog$lambda$0$0(this.f$0, shortcutItem, context, dialogInterface2, i2);
                }
            }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showShortcutActionDialog$lambda$0$0(WebBrowserFragment webBrowserFragment, BrowserShortcutsManager.ShortcutItem shortcutItem, Context context, DialogInterface dialogInterface, int i) {
        BrowserShortcutsManager browserShortcutsManager = webBrowserFragment.shortcutsManager;
        if (browserShortcutsManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("shortcutsManager");
            browserShortcutsManager = null;
        }
        browserShortcutsManager.removeShortcut(shortcutItem.getId());
        webBrowserFragment.renderShortcutChips();
        Toast.makeText(context, webBrowserFragment.getString(R.string.ui_browser_shortcut_deleted), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAddOrEditShortcutDialog(final BrowserShortcutsManager.ShortcutItem existingItem) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_add_browser_shortcut, (ViewGroup) null);
        TextView textView = (TextView) viewInflate.findViewById(R.id.tv_dialog_shortcut_title);
        final EditText editText = (EditText) viewInflate.findViewById(R.id.et_shortcut_title);
        final EditText editText2 = (EditText) viewInflate.findViewById(R.id.et_shortcut_url);
        Button button = (Button) viewInflate.findViewById(R.id.btn_use_current_page);
        ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.btn_close_shortcut_dialog);
        Button button2 = (Button) viewInflate.findViewById(R.id.btn_cancel_shortcut);
        Button button3 = (Button) viewInflate.findViewById(R.id.btn_save_shortcut);
        Button button4 = (Button) viewInflate.findViewById(R.id.btn_reset_shortcuts_default);
        boolean z = existingItem != null;
        textView.setText(getString(z ? R.string.ui_browser_shortcut_edit_title : R.string.ui_browser_shortcut_add_title));
        if (z) {
            Intrinsics.checkNotNull(existingItem);
            editText.setText(existingItem.getTitle());
            editText2.setText(existingItem.getUrl());
        } else {
            BrowserTab currentTab = getCurrentTab();
            String url = currentTab != null ? currentTab.getUrl() : null;
            if (url == null) {
                url = "";
            }
            String str = url;
            if (!StringsKt.isBlank(str) && !Intrinsics.areEqual(url, "about:blank") && !INSTANCE.isHomePage(url)) {
                editText2.setText(str);
                BrowserTab currentTab2 = getCurrentTab();
                String title = currentTab2 != null ? currentTab2.getTitle() : null;
                String str2 = title != null ? title : "";
                if (!StringsKt.isBlank(str2)) {
                    url = str2;
                }
                editText.setText(url);
            }
        }
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showAddOrEditShortcutDialog$lambda$1(this.f$0, editText2, editText, context, view);
            }
        });
        button4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showAddOrEditShortcutDialog$lambda$2(context, this, alertDialogCreate, view);
            }
        });
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        final boolean z2 = z;
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showAddOrEditShortcutDialog$lambda$5(editText, editText2, this, z2, existingItem, alertDialogCreate, context, view);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAddOrEditShortcutDialog$lambda$1(WebBrowserFragment webBrowserFragment, EditText editText, EditText editText2, Context context, View view) {
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        String url = currentTab != null ? currentTab.getUrl() : null;
        if (url == null) {
            url = "";
        }
        String str = url;
        if (!StringsKt.isBlank(str) && !Intrinsics.areEqual(url, "about:blank") && !INSTANCE.isHomePage(url)) {
            editText.setText(str);
            Editable text = editText2.getText();
            if (text == null || StringsKt.isBlank(text)) {
                BrowserTab currentTab2 = webBrowserFragment.getCurrentTab();
                String title = currentTab2 != null ? currentTab2.getTitle() : null;
                String str2 = title != null ? title : "";
                if (!StringsKt.isBlank(str2)) {
                    url = str2;
                }
                editText2.setText(url);
                return;
            }
            return;
        }
        Toast.makeText(context, R.string.ui_browser_no_open_page, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAddOrEditShortcutDialog$lambda$2(final Context context, final WebBrowserFragment webBrowserFragment, final AlertDialog alertDialog, View view) {
        new AlertDialog.Builder(context).setTitle(R.string.ui_browser_reset_defaults_title).setMessage(R.string.ui_browser_reset_defaults_message).setPositiveButton(R.string.common_yes, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda34
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WebBrowserFragment.showAddOrEditShortcutDialog$lambda$2$0(this.f$0, alertDialog, context, dialogInterface, i);
            }
        }).setNegativeButton(R.string.ui_browser_no, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAddOrEditShortcutDialog$lambda$2$0(WebBrowserFragment webBrowserFragment, AlertDialog alertDialog, Context context, DialogInterface dialogInterface, int i) {
        BrowserShortcutsManager browserShortcutsManager = webBrowserFragment.shortcutsManager;
        if (browserShortcutsManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("shortcutsManager");
            browserShortcutsManager = null;
        }
        browserShortcutsManager.resetToDefaults();
        webBrowserFragment.renderShortcutChips();
        alertDialog.dismiss();
        Toast.makeText(context, R.string.ui_browser_shortcuts_reset_done, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAddOrEditShortcutDialog$lambda$5(EditText editText, EditText editText2, WebBrowserFragment webBrowserFragment, boolean z, BrowserShortcutsManager.ShortcutItem shortcutItem, AlertDialog alertDialog, Context context, View view) {
        String string = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        String string2 = StringsKt.trim((CharSequence) editText2.getText().toString()).toString();
        if (StringsKt.isBlank(string2)) {
            editText2.setError(webBrowserFragment.getString(R.string.ui_browser_enter_url_error));
            return;
        }
        if (!StringsKt.startsWith(string2, "http://", true) && !StringsKt.startsWith(string2, "https://", true)) {
            string2 = "https://" + string2;
        }
        BrowserShortcutsManager browserShortcutsManager = null;
        if (z) {
            BrowserShortcutsManager browserShortcutsManager2 = webBrowserFragment.shortcutsManager;
            if (browserShortcutsManager2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("shortcutsManager");
            } else {
                browserShortcutsManager = browserShortcutsManager2;
            }
            Intrinsics.checkNotNull(shortcutItem);
            String id = shortcutItem.getId();
            String str = string;
            if (StringsKt.isBlank(str)) {
                str = string2;
            }
            browserShortcutsManager.updateShortcut(id, str, string2);
        } else {
            BrowserShortcutsManager browserShortcutsManager3 = webBrowserFragment.shortcutsManager;
            if (browserShortcutsManager3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("shortcutsManager");
            } else {
                browserShortcutsManager = browserShortcutsManager3;
            }
            String str2 = string;
            if (StringsKt.isBlank(str2)) {
                str2 = string2;
            }
            browserShortcutsManager.addShortcut(str2, string2);
        }
        webBrowserFragment.renderShortcutChips();
        alertDialog.dismiss();
        Toast.makeText(context, webBrowserFragment.getString(R.string.ui_browser_shortcut_saved), 0).show();
    }

    private final void updateAdBlockIcon() {
        if (this.btnAdBlock == null) {
            return;
        }
        BrowserAdBlockManager browserAdBlockManager = this.adBlockManager;
        ImageButton imageButton = null;
        if (browserAdBlockManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
            browserAdBlockManager = null;
        }
        int i = WhenMappings.$EnumSwitchMapping$0[browserAdBlockManager.getCurrentLevel().ordinal()];
        if (i == 1) {
            ImageButton imageButton2 = this.btnAdBlock;
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
                imageButton2 = null;
            }
            imageButton2.setColorFilter(Color.parseColor("#00E5FF"));
            ImageButton imageButton3 = this.btnAdBlock;
            if (imageButton3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
            } else {
                imageButton = imageButton3;
            }
            imageButton.setContentDescription(getString(R.string.ui_browser_adblock_cd_standard));
            return;
        }
        if (i == 2) {
            ImageButton imageButton4 = this.btnAdBlock;
            if (imageButton4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
                imageButton4 = null;
            }
            imageButton4.setColorFilter(Color.parseColor("#FFB300"));
            ImageButton imageButton5 = this.btnAdBlock;
            if (imageButton5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
            } else {
                imageButton = imageButton5;
            }
            imageButton.setContentDescription(getString(R.string.ui_browser_adblock_cd_light));
            return;
        }
        if (i != 3) {
            throw new NoWhenBranchMatchedException();
        }
        ImageButton imageButton6 = this.btnAdBlock;
        if (imageButton6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
            imageButton6 = null;
        }
        imageButton6.setColorFilter(Color.parseColor("#8E8EA0"));
        ImageButton imageButton7 = this.btnAdBlock;
        if (imageButton7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
        } else {
            imageButton = imageButton7;
        }
        imageButton.setContentDescription(getString(R.string.ui_browser_adblock_cd_off));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAdBlockDialog() {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_browser_adblock_settings, (ViewGroup) null);
        ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.btn_close_adblock_dialog);
        View viewFindViewById = viewInflate.findViewById(R.id.opt_adblock_standard);
        View viewFindViewById2 = viewInflate.findViewById(R.id.opt_adblock_light);
        View viewFindViewById3 = viewInflate.findViewById(R.id.opt_adblock_off);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.showAdBlockDialog$lambda$2(this.f$0, alertDialogCreate, context, view);
            }
        });
        viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.showAdBlockDialog$lambda$3(this.f$0, alertDialogCreate, context, view);
            }
        });
        viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.showAdBlockDialog$lambda$4(this.f$0, alertDialogCreate, context, view);
            }
        });
        alertDialogCreate.show();
    }

    private static final void showAdBlockDialog$applyLevel(WebBrowserFragment webBrowserFragment, AlertDialog alertDialog, Context context, BrowserAdBlockManager.AdBlockLevel adBlockLevel) throws Throwable {
        GeckoSession session;
        BrowserAdBlockManager browserAdBlockManager = webBrowserFragment.adBlockManager;
        if (browserAdBlockManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
            browserAdBlockManager = null;
        }
        browserAdBlockManager.setCurrentLevel(adBlockLevel);
        GhostGeckoRuntimeManager.INSTANCE.updateAdBlockLevel(adBlockLevel.getPrefValue());
        webBrowserFragment.updateAdBlockIcon();
        alertDialog.dismiss();
        Iterator<T> it = webBrowserFragment.tabs.iterator();
        while (true) {
            boolean z = false;
            if (!it.hasNext()) {
                break;
            }
            GeckoSessionSettings settings = ((BrowserTab) it.next()).getSession().getSettings();
            if (!webBrowserFragment.isAutoDispatchMode) {
                BrowserAdBlockManager browserAdBlockManager2 = webBrowserFragment.adBlockManager;
                if (browserAdBlockManager2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("adBlockManager");
                    browserAdBlockManager2 = null;
                }
                if (browserAdBlockManager2.isNetworkAdBlockingEnabled()) {
                    z = true;
                }
            }
            settings.setUseTrackingProtection(z);
        }
        Toast.makeText(context, webBrowserFragment.getString(R.string.ui_browser_adblock_changed_toast, webBrowserFragment.getString(adBlockLevel.getTitleRes())), 0).show();
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        if (currentTab == null || (session = currentTab.getSession()) == null) {
            return;
        }
        session.reload();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAdBlockDialog$lambda$2(WebBrowserFragment webBrowserFragment, AlertDialog alertDialog, Context context, View view) throws Throwable {
        showAdBlockDialog$applyLevel(webBrowserFragment, alertDialog, context, BrowserAdBlockManager.AdBlockLevel.STANDARD);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAdBlockDialog$lambda$3(WebBrowserFragment webBrowserFragment, AlertDialog alertDialog, Context context, View view) throws Throwable {
        showAdBlockDialog$applyLevel(webBrowserFragment, alertDialog, context, BrowserAdBlockManager.AdBlockLevel.LIGHT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAdBlockDialog$lambda$4(WebBrowserFragment webBrowserFragment, AlertDialog alertDialog, Context context, View view) throws Throwable {
        showAdBlockDialog$applyLevel(webBrowserFragment, alertDialog, context, BrowserAdBlockManager.AdBlockLevel.OFF);
    }

    private final void showVideoPickerDialog(final String pageTitle) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_browser_video_picker, (ViewGroup) null);
        TextView textView = (TextView) viewInflate.findViewById(R.id.tv_video_picker_subtitle);
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.rv_detected_videos);
        ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.btn_close_video_picker);
        Button button = (Button) viewInflate.findViewById(R.id.btn_cancel_video_picker);
        Button button2 = (Button) viewInflate.findViewById(R.id.btn_rescan_videos);
        textView.setText(getString(R.string.ui_browser_video_picker_subtitle, Integer.valueOf(getSniffedVideoUrls().size())));
        CopyOnWriteArrayList<SniffedMedia> sniffedVideoUrls = getSniffedVideoUrls();
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.WebBrowserFragment$showVideoPickerDialog$$inlined$compareBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Boolean.valueOf(((WebBrowserFragment.SniffedMedia) t).isAdOrPreview()), Boolean.valueOf(((WebBrowserFragment.SniffedMedia) t2).isAdOrPreview()));
            }
        };
        final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.WebBrowserFragment$showVideoPickerDialog$$inlined$thenByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Boolean.valueOf(((WebBrowserFragment.SniffedMedia) t2).isLikelyMainContent()), Boolean.valueOf(((WebBrowserFragment.SniffedMedia) t).isLikelyMainContent()));
            }
        };
        List mutableList = CollectionsKt.toMutableList((Collection) CollectionsKt.sortedWith(sniffedVideoUrls, new Comparator() { // from class: com.gunes.tv.WebBrowserFragment$showVideoPickerDialog$$inlined$thenByDescending$2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator2.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Integer.valueOf(((WebBrowserFragment.SniffedMedia) t2).getDurationSec()), Integer.valueOf(((WebBrowserFragment.SniffedMedia) t).getDurationSec()));
            }
        }));
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda117
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showVideoPickerDialog$lambda$5(alertDialogCreate, this, context, pageTitle, view);
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(context));
        recyclerView.setAdapter(new DetectedVideosAdapter(mutableList, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return WebBrowserFragment.showVideoPickerDialog$lambda$6(alertDialogCreate, this, pageTitle, (WebBrowserFragment.SniffedMedia) obj);
            }
        }));
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:16:0x0061  */
    public static final void showVideoPickerDialog$lambda$5(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment, Context context, String str, View view) {
        alertDialog.dismiss();
        webBrowserFragment.getSniffedVideoUrls().clear();
        webBrowserFragment.getSniffedSubtitles().clear();
        webBrowserFragment.updatePlayButtonState();
        Toast.makeText(context, R.string.ui_browser_rescanning_videos, 0).show();
        webBrowserFragment.triggerOnPageVideoScan(webBrowserFragment.getCurrentTab());
        BrowserTab currentTab = webBrowserFragment.getCurrentTab();
        String str2 = null;
        String url = currentTab != null ? currentTab.getUrl() : null;
        if (url == null) {
            url = "";
        }
        String detectedPlayerIframeUrl = webBrowserFragment.getDetectedPlayerIframeUrl();
        if (detectedPlayerIframeUrl == null) {
            str2 = url;
        } else {
            if (!StringsKt.isBlank(detectedPlayerIframeUrl)) {
                String lowerCase = detectedPlayerIframeUrl.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/m.php", false, 2, (Object) null)) {
                    str2 = detectedPlayerIframeUrl;
                }
            }
            if (str2 == null) {
                str2 = url;
            }
        }
        if (StringsKt.isBlank(str2) || Intrinsics.areEqual(str2, "about:blank")) {
            return;
        }
        webBrowserFragment.launchIframePlayer(str2, str, webBrowserFragment.buildBrowserPlayerHeaders(url));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showVideoPickerDialog$lambda$6(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment, String str, SniffedMedia selectedMedia) {
        Intrinsics.checkNotNullParameter(selectedMedia, "selectedMedia");
        alertDialog.dismiss();
        Log.d(webBrowserFragment.TAG, "🎬 Kullanıcı videoyu seçti: " + StringsKt.take(selectedMedia.getUrl(), 150));
        webBrowserFragment.launchResolvedPlayer(selectedMedia.getUrl(), str, selectedMedia.getHeaders(), webBrowserFragment.getSniffedSubtitles());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\b\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0014B)\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\u0004\b\t\u0010\nJ\u0018\u0010\u000b\u001a\u00020\u00022\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u000fH\u0016J\b\u0010\u0013\u001a\u00020\u000fH\u0016R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;", "onItemClick", "Lkotlin/Function1;", "", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final class DetectedVideosAdapter extends RecyclerView.Adapter<ViewHolder> {
        private final List<SniffedMedia> items;
        private final Function1<SniffedMedia, Unit> onItemClick;

        /* JADX WARN: Multi-variable type inference failed */
        public DetectedVideosAdapter(List<SniffedMedia> items, Function1<? super SniffedMedia, Unit> onItemClick) {
            Intrinsics.checkNotNullParameter(items, "items");
            Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
            this.items = items;
            this.onItemClick = onItemClick;
        }

        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0011\u0010\f\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\tR\u0011\u0010\u000e\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\t¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Landroid/view/View;)V", "tvBadge", "Landroid/widget/TextView;", "getTvBadge", "()Landroid/widget/TextView;", "tvRecommended", "getTvRecommended", "tvTitle", "getTvTitle", "tvUrl", "getTvUrl", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class ViewHolder extends RecyclerView.ViewHolder {
            public static final int $stable = 8;
            private final TextView tvBadge;
            private final TextView tvRecommended;
            private final TextView tvTitle;
            private final TextView tvUrl;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ViewHolder(View view) {
                super(view);
                Intrinsics.checkNotNullParameter(view, "view");
                View viewFindViewById = view.findViewById(R.id.tv_stream_format_badge);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.tvBadge = (TextView) viewFindViewById;
                View viewFindViewById2 = view.findViewById(R.id.tv_stream_recommended_badge);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.tvRecommended = (TextView) viewFindViewById2;
                View viewFindViewById3 = view.findViewById(R.id.tv_stream_title);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
                this.tvTitle = (TextView) viewFindViewById3;
                View viewFindViewById4 = view.findViewById(R.id.tv_stream_url_snippet);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
                this.tvUrl = (TextView) viewFindViewById4;
            }

            public final TextView getTvBadge() {
                return this.tvBadge;
            }

            public final TextView getTvRecommended() {
                return this.tvRecommended;
            }

            public final TextView getTvTitle() {
                return this.tvTitle;
            }

            public final TextView getTvUrl() {
                return this.tvUrl;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_browser_video_stream, parent, false);
            Intrinsics.checkNotNull(viewInflate);
            return new ViewHolder(viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(ViewHolder holder, int position) {
            String string;
            String strJoinToString$default;
            Intrinsics.checkNotNullParameter(holder, "holder");
            final SniffedMedia sniffedMedia = this.items.get(position);
            Context context = holder.itemView.getContext();
            int i = 8;
            if (sniffedMedia.isAdOrPreview()) {
                holder.getTvBadge().setText(context.getString(R.string.ui_browser_video_ad_badge));
                holder.getTvBadge().setBackgroundColor(Color.parseColor("#4A4A5A"));
                holder.getTvRecommended().setVisibility(8);
            } else {
                holder.getTvBadge().setText(sniffedMedia.getFormatType());
                holder.getTvBadge().setBackgroundColor(Color.parseColor("#00E5FF"));
                TextView tvRecommended = holder.getTvRecommended();
                if (sniffedMedia.isLikelyMainContent() || (position == 0 && !sniffedMedia.isAdOrPreview())) {
                    i = 0;
                }
                tvRecommended.setVisibility(i);
            }
            if (sniffedMedia.getDurationSec() > 0) {
                int durationSec = sniffedMedia.getDurationSec() / 3600;
                int durationSec2 = (sniffedMedia.getDurationSec() % 3600) / 60;
                int durationSec3 = sniffedMedia.getDurationSec() % 60;
                if (durationSec > 0) {
                    string = context.getString(R.string.ui_browser_duration_hm_format, Integer.valueOf(durationSec), Integer.valueOf(durationSec2));
                } else if (durationSec2 > 0) {
                    string = context.getString(R.string.ui_browser_duration_ms_format, Integer.valueOf(durationSec2), Integer.valueOf(durationSec3));
                } else {
                    string = context.getString(R.string.ui_browser_duration_s_format, Integer.valueOf(durationSec3));
                }
            } else {
                string = "";
            }
            Intrinsics.checkNotNull(string);
            ArrayList arrayList = new ArrayList();
            if (!StringsKt.isBlank(sniffedMedia.getResolution())) {
                arrayList.add(sniffedMedia.getResolution());
            }
            if (!StringsKt.isBlank(string)) {
                arrayList.add(string);
            }
            if (!StringsKt.isBlank(sniffedMedia.getDomain())) {
                arrayList.add(sniffedMedia.getDomain());
            }
            TextView tvTitle = holder.getTvTitle();
            if (!arrayList.isEmpty()) {
                strJoinToString$default = CollectionsKt.joinToString$default(arrayList, " • ", null, null, 0, null, null, 62, null);
            } else {
                String string2 = context.getString(R.string.ui_browser_video_stream_format, sniffedMedia.getFormatType());
                Intrinsics.checkNotNull(string2);
                strJoinToString$default = string2;
            }
            tvTitle.setText(strJoinToString$default);
            holder.getTvUrl().setText(sniffedMedia.getUrl());
            holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$DetectedVideosAdapter$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WebBrowserFragment.DetectedVideosAdapter.onBindViewHolder$lambda$0(this.f$0, sniffedMedia, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$0(DetectedVideosAdapter detectedVideosAdapter, SniffedMedia sniffedMedia, View view) {
            detectedVideosAdapter.onItemClick.invoke(sniffedMedia);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.items.size();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleIncognitoMode() {
        boolean z = this.isIncognitoMode;
        this.isIncognitoMode = !z;
        ImageButton imageButton = null;
        if (!z) {
            View view = this.topBarLayout;
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
                view = null;
            }
            view.setBackgroundResource(R.drawable.bg_browser_incognito_header);
            TextView textView = this.tvIncognitoBadge;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvIncognitoBadge");
                textView = null;
            }
            textView.setVisibility(0);
            ImageButton imageButton2 = this.btnIncognito;
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnIncognito");
            } else {
                imageButton = imageButton2;
            }
            imageButton.setColorFilter(Color.parseColor("#BB86FC"));
            Toast.makeText(requireContext(), getString(R.string.ui_browser_incognito_on), 0).show();
            return;
        }
        View view2 = this.topBarLayout;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("topBarLayout");
            view2 = null;
        }
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        view2.setBackgroundColor(appColors.surface(contextRequireContext));
        TextView textView2 = this.tvIncognitoBadge;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvIncognitoBadge");
            textView2 = null;
        }
        textView2.setVisibility(8);
        ImageButton imageButton3 = this.btnIncognito;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnIncognito");
        } else {
            imageButton = imageButton3;
        }
        imageButton.clearColorFilter();
        INSTANCE.clearSavedState();
        Toast.makeText(requireContext(), getString(R.string.ui_browser_incognito_off), 0).show();
    }

    /* JADX WARN: Code duplicated, block: B:179:0x0261  */
    /* JADX WARN: Code duplicated, block: B:187:0x0276  */
    /* JADX WARN: Code duplicated, block: B:195:0x028b  */
    /* JADX WARN: Code duplicated, block: B:203:0x02a0  */
    /* JADX WARN: Code duplicated, block: B:388:0x04f9  */
    /* JADX WARN: Code duplicated, block: B:420:0x0558  */
    /* JADX WARN: Code duplicated, block: B:422:0x055c  */
    /* JADX WARN: Code duplicated, block: B:425:0x0568  */
    /* JADX WARN: Code duplicated, block: B:427:0x056c  */
    /* JADX WARN: Code duplicated, block: B:430:0x0578  */
    /* JADX WARN: Code duplicated, block: B:432:0x057c  */
    /* JADX WARN: Code duplicated, block: B:451:0x05b5  */
    /* JADX WARN: Code duplicated, block: B:453:0x05b9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:454:0x05bb  */
    /* JADX WARN: Code duplicated, block: B:457:0x05c7  */
    /* JADX WARN: Code duplicated, block: B:459:0x05cb  */
    /* JADX WARN: Code duplicated, block: B:463:0x05d4  */
    /* JADX WARN: Code duplicated, block: B:471:0x05e9  */
    /* JADX WARN: Code duplicated, block: B:473:0x05ed A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:474:0x05ef  */
    /* JADX WARN: Code duplicated, block: B:477:0x05fb  */
    /* JADX WARN: Code duplicated, block: B:479:0x05ff A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:480:0x0601  */
    /* JADX WARN: Code duplicated, block: B:485:0x0610  */
    public final boolean handleRemoteKeyEvent(KeyEvent event) throws Throwable {
        View view;
        boolean z;
        boolean z2;
        boolean z3;
        boolean z4;
        boolean z5;
        boolean z6;
        boolean z7;
        LinearLayout linearLayout;
        EditText editText;
        ImageButton imageButton;
        ImageButton imageButton2;
        LinearLayout linearLayout2;
        LinearLayout linearLayout3;
        ImageButton imageButton3;
        EditText editText2;
        ImageButton imageButton4;
        ImageButton imageButton5;
        ImageButton imageButton6;
        ImageButton imageButton7;
        ImageButton imageButton8;
        TextView textView;
        ImageButton imageButton9;
        View view2;
        Object obj;
        Object obj2;
        ImageButton imageButton10;
        View view3;
        CustomBottomNavBar bottomNavigation$app_release;
        Intrinsics.checkNotNullParameter(event, "event");
        if (!isAdded() || isHidden() || (view = getView()) == null || view.getVisibility() != 0) {
            return false;
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null && (mainActivity.getDrawerLayout$app_release().isDrawerOpen(8388611) || mainActivity.getDrawerLayout$app_release().isDrawerVisible(8388611))) {
            return false;
        }
        if (this.isMouseModeActive) {
            int keyCode = event.getKeyCode();
            if (keyCode == 4) {
                if (event.getAction() == 1) {
                    if (this.isAutoDispatchMode) {
                        showCancelAutoDispatchDialog();
                        return true;
                    }
                    toggleMouseMode$app_release(false);
                }
                return true;
            }
            if (keyCode != 66 && keyCode != 160) {
                if (keyCode != 92) {
                    if (keyCode != 93) {
                        if (keyCode != 166) {
                            if (keyCode != 167) {
                                switch (keyCode) {
                                    case 19:
                                        int action = event.getAction();
                                        if (action != 0) {
                                            if (action == 1) {
                                                this.isUpPressed = false;
                                                if (!this.isDownPressed && !this.isLeftPressed && !this.isRightPressed) {
                                                    this.pressStartTime = 0L;
                                                    this.mouseSpeed = this.MIN_MOUSE_SPEED;
                                                }
                                            }
                                        } else if (!this.isUpPressed) {
                                            this.isUpPressed = true;
                                            if (this.pressStartTime == 0) {
                                                this.pressStartTime = SystemClock.uptimeMillis();
                                            }
                                            this.mouseTickerHandler.removeCallbacks(this.mouseTickerRunnable);
                                            this.mouseTickerHandler.post(this.mouseTickerRunnable);
                                        }
                                        return true;
                                    case 20:
                                        int action2 = event.getAction();
                                        if (action2 != 0) {
                                            if (action2 == 1) {
                                                this.isDownPressed = false;
                                                if (!this.isUpPressed && !this.isLeftPressed && !this.isRightPressed) {
                                                    this.pressStartTime = 0L;
                                                    this.mouseSpeed = this.MIN_MOUSE_SPEED;
                                                }
                                            }
                                        } else if (!this.isDownPressed) {
                                            this.isDownPressed = true;
                                            if (this.pressStartTime == 0) {
                                                this.pressStartTime = SystemClock.uptimeMillis();
                                            }
                                            this.mouseTickerHandler.removeCallbacks(this.mouseTickerRunnable);
                                            this.mouseTickerHandler.post(this.mouseTickerRunnable);
                                        }
                                        return true;
                                    case 21:
                                        int action3 = event.getAction();
                                        if (action3 != 0) {
                                            if (action3 == 1) {
                                                this.isLeftPressed = false;
                                                if (!this.isUpPressed && !this.isDownPressed && !this.isRightPressed) {
                                                    this.pressStartTime = 0L;
                                                    this.mouseSpeed = this.MIN_MOUSE_SPEED;
                                                }
                                            }
                                        } else if (!this.isLeftPressed) {
                                            this.isLeftPressed = true;
                                            if (this.pressStartTime == 0) {
                                                this.pressStartTime = SystemClock.uptimeMillis();
                                            }
                                            this.mouseTickerHandler.removeCallbacks(this.mouseTickerRunnable);
                                            this.mouseTickerHandler.post(this.mouseTickerRunnable);
                                        }
                                        return true;
                                    case 22:
                                        int action4 = event.getAction();
                                        if (action4 != 0) {
                                            if (action4 == 1) {
                                                this.isRightPressed = false;
                                                if (!this.isUpPressed && !this.isDownPressed && !this.isLeftPressed) {
                                                    this.pressStartTime = 0L;
                                                    this.mouseSpeed = this.MIN_MOUSE_SPEED;
                                                }
                                            }
                                        } else if (!this.isRightPressed) {
                                            this.isRightPressed = true;
                                            if (this.pressStartTime == 0) {
                                                this.pressStartTime = SystemClock.uptimeMillis();
                                            }
                                            this.mouseTickerHandler.removeCallbacks(this.mouseTickerRunnable);
                                            this.mouseTickerHandler.post(this.mouseTickerRunnable);
                                        }
                                        return true;
                                }
                            }
                        }
                    }
                    if (event.getAction() == 0) {
                        scrollGeckoBy(getCurrentTab(), 0, 350);
                    }
                    return true;
                }
                if (event.getAction() == 0) {
                    scrollGeckoBy(getCurrentTab(), 0, -350);
                }
                return true;
            }
            this.longOkHandler.removeCallbacks(this.longOkRunnable);
            this.isLongOkTriggered = false;
            int action5 = event.getAction();
            if (action5 != 0) {
                if (action5 == 1) {
                    this.isOkPressed = false;
                    dispatchMouseClick(1);
                }
            } else if (event.getRepeatCount() == 0) {
                this.isOkPressed = true;
                dispatchMouseClick(0);
            }
            return true;
        }
        boolean z8 = event.getKeyCode() == 23 || event.getKeyCode() == 66 || event.getKeyCode() == 160;
        BrowserTab currentTab = getCurrentTab();
        GeckoView geckoView = currentTab != null ? currentTab.getGeckoView() : null;
        FragmentActivity activity2 = getActivity();
        MainActivity mainActivity2 = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
        if (mainActivity2 != null && (bottomNavigation$app_release = mainActivity2.getBottomNavigation$app_release()) != null && bottomNavigation$app_release.hasFocus()) {
            if (event.getAction() == 0) {
                int keyCode2 = event.getKeyCode();
                if (keyCode2 == 19) {
                    if (!isTabPageInteractive(currentTab)) {
                        focusTopBarSafe();
                        Unit unit = Unit.INSTANCE;
                    } else if (geckoView != null) {
                        Boolean.valueOf(geckoView.requestFocus());
                    }
                    return true;
                }
                if (keyCode2 == 20) {
                    return true;
                }
            }
            return false;
        }
        boolean z9 = geckoView != null && geckoView.hasFocus();
        EditText editText3 = this.etUrl;
        if (editText3 == null) {
            z = false;
        } else {
            if (editText3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                editText3 = null;
            }
            if (editText3.hasFocus()) {
                z = true;
            } else {
                z = false;
            }
        }
        LinearLayout linearLayout4 = this.layoutShortcutChips;
        if (linearLayout4 == null) {
            z2 = false;
        } else {
            if (linearLayout4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                linearLayout4 = null;
            }
            if (linearLayout4.hasFocus()) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        LinearLayout linearLayout5 = this.layoutBrowserTabs;
        if (linearLayout5 == null) {
            z3 = false;
        } else {
            if (linearLayout5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                linearLayout5 = null;
            }
            if (linearLayout5.hasFocus()) {
                z3 = true;
            } else {
                z3 = false;
            }
        }
        View view4 = this.btnPlayInPlayer;
        if (view4 == null) {
            z4 = false;
        } else {
            if (view4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
                view4 = null;
            }
            if (view4.hasFocus()) {
                z4 = true;
            } else {
                z4 = false;
            }
        }
        boolean z10 = z && isTvBrowserMode() && !this.isUrlEditModeActive;
        if (!z8 || (z && this.isUrlEditModeActive)) {
            z2 = z2;
        } else {
            int action6 = event.getAction();
            if (action6 != 0) {
                if (action6 == 1) {
                    this.longOkHandler.removeCallbacks(this.longOkRunnable);
                    if (this.isLongOkTriggered) {
                        this.isLongOkTriggered = false;
                        return true;
                    }
                    if (z10) {
                        enterUrlEditMode(false);
                        return true;
                    }
                    if (z4) {
                        View view5 = this.btnPlayInPlayer;
                        if (view5 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
                            view3 = null;
                        } else {
                            view3 = view5;
                        }
                        view3.performClick();
                        return true;
                    }
                }
                z2 = z2;
            } else {
                if (event.getRepeatCount() == 0) {
                    this.isLongOkTriggered = false;
                    this.okDownTimestamp = SystemClock.uptimeMillis();
                    this.longOkHandler.removeCallbacks(this.longOkRunnable);
                    this.longOkHandler.postDelayed(this.longOkRunnable, this.LONG_PRESS_THRESHOLD_MS);
                } else if (this.isLongOkTriggered) {
                    return true;
                }
                if (z10) {
                    return true;
                }
            }
        }
        if (event.getKeyCode() == 4) {
            int action7 = event.getAction();
            if (action7 != 0) {
                if (action7 == 1) {
                    if (z && this.isUrlEditModeActive) {
                        exitUrlEditMode(true);
                        return true;
                    }
                    if (this.isAutoDispatchMode) {
                        showCancelAutoDispatchDialog();
                        return true;
                    }
                    if (this.isFullScreenWebMode) {
                        toggleFullScreenWebMode(false);
                        return true;
                    }
                    if (z9) {
                        if (!isTabPageInteractive(currentTab)) {
                            focusTopBarSafe();
                            return true;
                        }
                        if (currentTab != null && currentTab.getCanGoBack()) {
                            currentTab.getSession().goBack();
                            return true;
                        }
                        ImageButton imageButton11 = this.btnHome;
                        if (imageButton11 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnHome");
                            imageButton10 = null;
                        } else {
                            imageButton10 = imageButton11;
                        }
                        imageButton10.requestFocus();
                        Toast.makeText(getContext(), getString(R.string.ui_browser_press_back_again_to_exit), 0).show();
                        return true;
                    }
                    if (this.tabs.size() > 1) {
                        closeTab(this.activeTabIndex);
                        return true;
                    }
                    OnBackPressedCallback onBackPressedCallback = this.browserBackCallback;
                    if (onBackPressedCallback != null) {
                        onBackPressedCallback.setEnabled(false);
                        Unit unit2 = Unit.INSTANCE;
                    }
                    requireActivity().getOnBackPressedDispatcher().onBackPressed();
                    OnBackPressedCallback onBackPressedCallback2 = this.browserBackCallback;
                    if (onBackPressedCallback2 != null) {
                        onBackPressedCallback2.setEnabled(true);
                        Unit unit3 = Unit.INSTANCE;
                    }
                }
            }
            return true;
        }
        if (z10 && (event.getKeyCode() == 21 || event.getKeyCode() == 22)) {
            if (event.getAction() == 0) {
                if (event.getKeyCode() == 21) {
                    ImageButton imageButton12 = this.btnHome;
                    if (imageButton12 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnHome");
                        imageButton12 = null;
                    }
                    ImageButton imageButton13 = this.btnRefresh;
                    if (imageButton13 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnRefresh");
                        imageButton13 = null;
                    }
                    ImageButton imageButton14 = this.btnForward;
                    if (imageButton14 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnForward");
                        imageButton14 = null;
                    }
                    ImageButton imageButton15 = this.btnBack;
                    if (imageButton15 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBack");
                        imageButton15 = null;
                    }
                    Iterator it = CollectionsKt.listOf((Object[]) new ImageButton[]{imageButton12, imageButton13, imageButton14, imageButton15}).iterator();
                    while (true) {
                        if (it.hasNext()) {
                            Object next = it.next();
                            ImageButton imageButton16 = (ImageButton) next;
                            if (imageButton16.getVisibility() == 0 && imageButton16.isEnabled()) {
                                obj2 = next;
                            }
                        } else {
                            obj2 = null;
                        }
                    }
                    ImageButton imageButton17 = (ImageButton) obj2;
                    if (imageButton17 != null) {
                        Boolean.valueOf(imageButton17.requestFocus());
                    }
                } else {
                    View[] viewArr = new View[4];
                    ImageButton imageButton18 = this.btnClearUrl;
                    if (imageButton18 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnClearUrl");
                        imageButton18 = null;
                    }
                    viewArr[0] = imageButton18;
                    ImageButton imageButton19 = this.btnBookmark;
                    if (imageButton19 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
                        imageButton19 = null;
                    }
                    viewArr[1] = imageButton19;
                    ImageButton imageButton20 = this.btnGo;
                    if (imageButton20 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnGo");
                        imageButton20 = null;
                    }
                    viewArr[2] = imageButton20;
                    View view6 = this.btnBrowserMouse;
                    if (view6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
                        view6 = null;
                    }
                    viewArr[3] = view6;
                    Iterator it2 = CollectionsKt.listOf((Object[]) viewArr).iterator();
                    while (true) {
                        if (it2.hasNext()) {
                            Object next2 = it2.next();
                            View view7 = (View) next2;
                            if (view7.getVisibility() == 0 && view7.isEnabled()) {
                                obj = next2;
                            }
                        } else {
                            obj = null;
                        }
                    }
                    View view8 = (View) obj;
                    if (view8 != null) {
                        Boolean.valueOf(view8.requestFocus());
                    }
                }
            }
            return true;
        }
        if (event.getAction() != 0) {
            return false;
        }
        FragmentActivity activity3 = getActivity();
        View currentFocus = activity3 != null ? activity3.getCurrentFocus() : null;
        boolean z11 = event.getKeyCode() == 19 || event.getKeyCode() == 20 || event.getKeyCode() == 21 || event.getKeyCode() == 22;
        if ((currentFocus == null || currentFocus.getVisibility() != 0) && z11) {
            requestSafeInitialTabFocus(currentTab);
            return true;
        }
        boolean zIsTabPageInteractive = isTabPageInteractive(currentTab);
        View view9 = this.layoutTopBarSingleRow;
        boolean z12 = view9 != null && view9.getVisibility() == 0;
        View view10 = this.layoutTabBarRow;
        if (view10 == null) {
            z5 = false;
        } else {
            if (view10 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutTabBarRow");
                view10 = null;
            }
            if (view10.getVisibility() != 0) {
                z5 = false;
            } else {
                LinearLayout linearLayout6 = this.layoutBrowserTabs;
                if (linearLayout6 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                    linearLayout6 = null;
                }
                if (linearLayout6.getChildCount() > 0) {
                    z5 = true;
                } else {
                    z5 = false;
                }
            }
        }
        ImageButton imageButton21 = this.btnBack;
        if (imageButton21 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBack");
            imageButton21 = null;
        }
        if (imageButton21.hasFocus()) {
            z6 = true;
        } else {
            ImageButton imageButton22 = this.btnForward;
            if (imageButton22 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnForward");
                imageButton22 = null;
            }
            if (imageButton22.hasFocus()) {
                z6 = true;
            } else {
                ImageButton imageButton23 = this.btnRefresh;
                if (imageButton23 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnRefresh");
                    imageButton23 = null;
                }
                if (imageButton23.hasFocus()) {
                    z6 = true;
                } else {
                    ImageButton imageButton24 = this.btnHome;
                    if (imageButton24 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnHome");
                        imageButton24 = null;
                    }
                    if (imageButton24.hasFocus()) {
                        z6 = true;
                    } else {
                        View view11 = this.btnBrowserMouse;
                        if (view11 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserMouse");
                            view11 = null;
                        }
                        if (view11.hasFocus()) {
                            z6 = true;
                        } else {
                            View view12 = this.btnQuickActions;
                            if (view12 == null) {
                                imageButton6 = this.btnAdBlock;
                                if (imageButton6 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
                                    imageButton6 = null;
                                }
                                if (imageButton6.hasFocus()) {
                                    z6 = true;
                                } else {
                                    imageButton7 = this.btnIncognito;
                                    if (imageButton7 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("btnIncognito");
                                        imageButton7 = null;
                                    }
                                    if (imageButton7.hasFocus()) {
                                        z6 = true;
                                    } else {
                                        imageButton8 = this.btnDesktopToggle;
                                        if (imageButton8 == null) {
                                            Intrinsics.throwUninitializedPropertyAccessException("btnDesktopToggle");
                                            imageButton8 = null;
                                        }
                                        if (!imageButton8.hasFocus() || ((textView = this.btnBrowserZoom) != null && textView.hasFocus())) {
                                            z6 = true;
                                        } else {
                                            ImageButton imageButton25 = this.btnBookmarksList;
                                            if (imageButton25 == null) {
                                                Intrinsics.throwUninitializedPropertyAccessException("btnBookmarksList");
                                                imageButton25 = null;
                                            }
                                            if (imageButton25.hasFocus()) {
                                                z6 = true;
                                            } else {
                                                ImageButton imageButton26 = this.btnHistory;
                                                if (imageButton26 == null) {
                                                    imageButton9 = this.btnBrowserFullscreen;
                                                    if (imageButton9 == null) {
                                                        view2 = this.layoutBtnBrowserTabs;
                                                        if (view2 == null && view2.hasFocus()) {
                                                            z6 = true;
                                                        } else {
                                                            z6 = false;
                                                        }
                                                    } else {
                                                        if (imageButton9 == null) {
                                                            Intrinsics.throwUninitializedPropertyAccessException("btnBrowserFullscreen");
                                                            imageButton9 = null;
                                                        }
                                                        if (imageButton9.hasFocus()) {
                                                            z6 = true;
                                                        } else {
                                                            view2 = this.layoutBtnBrowserTabs;
                                                            if (view2 == null) {
                                                            }
                                                            z6 = false;
                                                        }
                                                    }
                                                } else {
                                                    if (imageButton26 == null) {
                                                        Intrinsics.throwUninitializedPropertyAccessException("btnHistory");
                                                        imageButton26 = null;
                                                    }
                                                    if (imageButton26.hasFocus()) {
                                                        z6 = true;
                                                    } else {
                                                        imageButton9 = this.btnBrowserFullscreen;
                                                        if (imageButton9 == null) {
                                                            view2 = this.layoutBtnBrowserTabs;
                                                            if (view2 == null) {
                                                            }
                                                            z6 = false;
                                                        } else {
                                                            if (imageButton9 == null) {
                                                                Intrinsics.throwUninitializedPropertyAccessException("btnBrowserFullscreen");
                                                                imageButton9 = null;
                                                            }
                                                            if (imageButton9.hasFocus()) {
                                                                view2 = this.layoutBtnBrowserTabs;
                                                                if (view2 == null) {
                                                                }
                                                                z6 = false;
                                                            } else {
                                                                z6 = true;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            } else {
                                if (view12 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnQuickActions");
                                    view12 = null;
                                }
                                if (view12.hasFocus()) {
                                    z6 = true;
                                } else {
                                    imageButton6 = this.btnAdBlock;
                                    if (imageButton6 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("btnAdBlock");
                                        imageButton6 = null;
                                    }
                                    if (imageButton6.hasFocus()) {
                                        z6 = true;
                                    } else {
                                        imageButton7 = this.btnIncognito;
                                        if (imageButton7 == null) {
                                            Intrinsics.throwUninitializedPropertyAccessException("btnIncognito");
                                            imageButton7 = null;
                                        }
                                        if (imageButton7.hasFocus()) {
                                            z6 = true;
                                        } else {
                                            imageButton8 = this.btnDesktopToggle;
                                            if (imageButton8 == null) {
                                                Intrinsics.throwUninitializedPropertyAccessException("btnDesktopToggle");
                                                imageButton8 = null;
                                            }
                                            if (imageButton8.hasFocus()) {
                                                z6 = true;
                                            } else {
                                                z6 = true;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        if (!z) {
            ImageButton imageButton27 = this.btnClearUrl;
            if (imageButton27 == null) {
                imageButton4 = this.btnBookmark;
                if (imageButton4 == null) {
                    imageButton5 = this.btnGo;
                    if (imageButton5 != null) {
                        if (imageButton5 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnGo");
                            imageButton5 = null;
                        }
                        z7 = imageButton5.hasFocus();
                    }
                } else {
                    if (imageButton4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
                        imageButton4 = null;
                    }
                    if (!imageButton4.hasFocus()) {
                        imageButton5 = this.btnGo;
                        if (imageButton5 != null) {
                            if (imageButton5 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnGo");
                                imageButton5 = null;
                            }
                            if (imageButton5.hasFocus()) {
                            }
                        }
                    }
                }
            } else {
                if (imageButton27 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnClearUrl");
                    imageButton27 = null;
                }
                if (!imageButton27.hasFocus()) {
                    imageButton4 = this.btnBookmark;
                    if (imageButton4 == null) {
                        imageButton5 = this.btnGo;
                        if (imageButton5 != null) {
                            if (imageButton5 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnGo");
                                imageButton5 = null;
                            }
                            if (imageButton5.hasFocus()) {
                            }
                        }
                    } else {
                        if (imageButton4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnBookmark");
                            imageButton4 = null;
                        }
                        if (!imageButton4.hasFocus()) {
                            imageButton5 = this.btnGo;
                            if (imageButton5 != null) {
                                if (imageButton5 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnGo");
                                    imageButton5 = null;
                                }
                                if (imageButton5.hasFocus()) {
                                }
                            }
                        }
                    }
                }
            }
        }
        int keyCode3 = event.getKeyCode();
        if (keyCode3 != 92) {
            if (keyCode3 != 93) {
                if (keyCode3 != 166) {
                    if (keyCode3 != 167) {
                        switch (keyCode3) {
                            case 19:
                                if (z && this.isUrlEditModeActive) {
                                    exitUrlEditMode(true);
                                }
                                if (z9) {
                                    if (zIsTabPageInteractive) {
                                        return false;
                                    }
                                    focusTopBarSafe();
                                    return true;
                                }
                                if (isDownloadStripFocused()) {
                                    LinearLayout linearLayout7 = this.layoutShortcutChips;
                                    if (linearLayout7 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                                        linearLayout7 = null;
                                    }
                                    if (linearLayout7.getChildCount() > 0) {
                                        LinearLayout linearLayout8 = this.layoutShortcutChips;
                                        if (linearLayout8 == null) {
                                            Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                                            linearLayout2 = null;
                                        } else {
                                            linearLayout2 = linearLayout8;
                                        }
                                        linearLayout2.getChildAt(0).requestFocus();
                                    } else {
                                        ImageButton imageButton28 = this.btnHome;
                                        if (imageButton28 == null) {
                                            Intrinsics.throwUninitializedPropertyAccessException("btnHome");
                                            imageButton2 = null;
                                        } else {
                                            imageButton2 = imageButton28;
                                        }
                                        imageButton2.requestFocus();
                                    }
                                    return true;
                                }
                                if (z2) {
                                    ImageButton imageButton29 = this.btnHome;
                                    if (imageButton29 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("btnHome");
                                        imageButton = null;
                                    } else {
                                        imageButton = imageButton29;
                                    }
                                    imageButton.requestFocus();
                                    return true;
                                }
                                if (!z12 && z6) {
                                    EditText editText4 = this.etUrl;
                                    if (editText4 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                                        editText = null;
                                    } else {
                                        editText = editText4;
                                    }
                                    editText.requestFocus();
                                    return true;
                                }
                                if (!z7 && (!z12 || !z6)) {
                                    return false;
                                }
                                if (z5) {
                                    int i = this.activeTabIndex;
                                    LinearLayout linearLayout9 = this.layoutBrowserTabs;
                                    if (linearLayout9 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                                        linearLayout9 = null;
                                    }
                                    int iCoerceIn = RangesKt.coerceIn(i, 0, linearLayout9.getChildCount() - 1);
                                    LinearLayout linearLayout10 = this.layoutBrowserTabs;
                                    if (linearLayout10 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserTabs");
                                        linearLayout = null;
                                    } else {
                                        linearLayout = linearLayout10;
                                    }
                                    View childAt = linearLayout.getChildAt(iCoerceIn);
                                    if (childAt != null) {
                                        Boolean.valueOf(childAt.requestFocus());
                                    }
                                }
                                return true;
                            case 20:
                                if (z && this.isUrlEditModeActive) {
                                    exitUrlEditMode(true);
                                }
                                if (z3) {
                                    EditText editText5 = this.etUrl;
                                    if (editText5 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("etUrl");
                                        editText2 = null;
                                    } else {
                                        editText2 = editText5;
                                    }
                                    editText2.requestFocus();
                                    return true;
                                }
                                if (!z12 && z7) {
                                    ImageButton imageButton30 = this.btnHome;
                                    if (imageButton30 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("btnHome");
                                        imageButton3 = null;
                                    } else {
                                        imageButton3 = imageButton30;
                                    }
                                    imageButton3.requestFocus();
                                    return true;
                                }
                                if (z6 || (z12 && z7)) {
                                    LinearLayout linearLayout11 = this.layoutShortcutChips;
                                    if (linearLayout11 == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                                        linearLayout11 = null;
                                    }
                                    if (linearLayout11.getChildCount() > 0) {
                                        LinearLayout linearLayout12 = this.layoutShortcutChips;
                                        if (linearLayout12 == null) {
                                            Intrinsics.throwUninitializedPropertyAccessException("layoutShortcutChips");
                                            linearLayout3 = null;
                                        } else {
                                            linearLayout3 = linearLayout12;
                                        }
                                        Boolean.valueOf(linearLayout3.getChildAt(0).requestFocus());
                                    } else {
                                        if (requestDownloadStripFocus()) {
                                            return true;
                                        }
                                        if (!zIsTabPageInteractive) {
                                            FragmentActivity activity4 = getActivity();
                                            MainActivity mainActivity3 = activity4 instanceof MainActivity ? (MainActivity) activity4 : null;
                                            if (mainActivity3 != null) {
                                                mainActivity3.requestBottomNavFocus();
                                                Unit unit4 = Unit.INSTANCE;
                                            }
                                        } else if (geckoView != null) {
                                            Boolean.valueOf(geckoView.requestFocus());
                                        }
                                    }
                                    return true;
                                }
                                if (z2) {
                                    if (requestDownloadStripFocus()) {
                                        return true;
                                    }
                                    if (!zIsTabPageInteractive) {
                                        FragmentActivity activity5 = getActivity();
                                        MainActivity mainActivity4 = activity5 instanceof MainActivity ? (MainActivity) activity5 : null;
                                        if (mainActivity4 != null) {
                                            mainActivity4.requestBottomNavFocus();
                                            Unit unit5 = Unit.INSTANCE;
                                        }
                                    } else if (geckoView != null) {
                                        Boolean.valueOf(geckoView.requestFocus());
                                    }
                                    return true;
                                }
                                if (isDownloadStripFocused()) {
                                    if (!zIsTabPageInteractive) {
                                        FragmentActivity activity6 = getActivity();
                                        MainActivity mainActivity5 = activity6 instanceof MainActivity ? (MainActivity) activity6 : null;
                                        if (mainActivity5 != null) {
                                            mainActivity5.requestBottomNavFocus();
                                            Unit unit6 = Unit.INSTANCE;
                                        }
                                    } else if (geckoView != null) {
                                        Boolean.valueOf(geckoView.requestFocus());
                                    }
                                    return true;
                                }
                                if (z9) {
                                    if (zIsTabPageInteractive) {
                                        return false;
                                    }
                                    FragmentActivity activity7 = getActivity();
                                    MainActivity mainActivity6 = activity7 instanceof MainActivity ? (MainActivity) activity7 : null;
                                    if (mainActivity6 != null) {
                                        mainActivity6.requestBottomNavFocus();
                                        Unit unit7 = Unit.INSTANCE;
                                    }
                                    return true;
                                }
                                if (!zIsTabPageInteractive) {
                                    FragmentActivity activity8 = getActivity();
                                    MainActivity mainActivity7 = activity8 instanceof MainActivity ? (MainActivity) activity8 : null;
                                    if (mainActivity7 != null) {
                                        mainActivity7.requestBottomNavFocus();
                                        Unit unit8 = Unit.INSTANCE;
                                    }
                                } else if (geckoView != null) {
                                    Boolean.valueOf(geckoView.requestFocus());
                                }
                                return true;
                            case 21:
                                ImageButton imageButton31 = this.btnBack;
                                if (imageButton31 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnBack");
                                    imageButton31 = null;
                                }
                                if (!imageButton31.hasFocus()) {
                                    if (!z9 || zIsTabPageInteractive) {
                                        return false;
                                    }
                                    focusTopBarSafe();
                                    return true;
                                }
                                FragmentActivity activity9 = getActivity();
                                MainActivity mainActivity8 = activity9 instanceof MainActivity ? (MainActivity) activity9 : null;
                                if (mainActivity8 != null) {
                                    MainActivityDrawerKt.openDrawer(mainActivity8);
                                    Unit unit9 = Unit.INSTANCE;
                                }
                                return true;
                            case 22:
                                if (!z9 || zIsTabPageInteractive) {
                                    return false;
                                }
                                focusTopBarSafe();
                                return true;
                            default:
                                return false;
                        }
                    }
                }
            }
            scrollGeckoBy(getCurrentTab(), 0, 450);
            return true;
        }
        scrollGeckoBy(getCurrentTab(), 0, -450);
        return true;
    }

    private final void setupDraggablePlayButton() {
        final int scaledTouchSlop = ViewConfiguration.get(requireContext()).getScaledTouchSlop();
        final Ref.FloatRef floatRef = new Ref.FloatRef();
        final Ref.FloatRef floatRef2 = new Ref.FloatRef();
        final Ref.FloatRef floatRef3 = new Ref.FloatRef();
        final Ref.FloatRef floatRef4 = new Ref.FloatRef();
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        final Ref.BooleanRef booleanRef2 = new Ref.BooleanRef();
        View view = this.btnPlayInPlayer;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
            view = null;
        }
        view.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda116
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return WebBrowserFragment.setupDraggablePlayButton$lambda$0(floatRef, floatRef2, floatRef3, floatRef4, booleanRef, booleanRef2, this, scaledTouchSlop, view2, motionEvent);
            }
        });
    }

    private static final boolean setupDraggablePlayButton$isDownloadZone(WebBrowserFragment webBrowserFragment, float f) {
        View view = webBrowserFragment.dividerFabDownload;
        if (view != null) {
            View view2 = null;
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("dividerFabDownload");
                view = null;
            }
            if (view.getVisibility() == 0) {
                View view3 = webBrowserFragment.dividerFabDownload;
                if (view3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("dividerFabDownload");
                } else {
                    view2 = view3;
                }
                if (f >= view2.getLeft()) {
                    return true;
                }
            }
        }
        return false;
    }

    private static final void setupDraggablePlayButton$resetPressAlpha(WebBrowserFragment webBrowserFragment) {
        View view = webBrowserFragment.layoutPlayInFab;
        ImageView imageView = null;
        if (view != null) {
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutPlayInFab");
                view = null;
            }
            view.setAlpha(1.0f);
        }
        ImageView imageView2 = webBrowserFragment.btnDownloadInFab;
        if (imageView2 != null) {
            if (imageView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnDownloadInFab");
            } else {
                imageView = imageView2;
            }
            imageView.setAlpha(1.0f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final boolean setupDraggablePlayButton$lambda$0(Ref.FloatRef floatRef, Ref.FloatRef floatRef2, Ref.FloatRef floatRef3, Ref.FloatRef floatRef4, Ref.BooleanRef booleanRef, Ref.BooleanRef booleanRef2, WebBrowserFragment webBrowserFragment, int i, View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        View view2 = null;
        ImageView imageView = null;
        if (actionMasked == 0) {
            floatRef.element = motionEvent.getRawX();
            floatRef2.element = motionEvent.getRawY();
            floatRef3.element = view.getX();
            floatRef4.element = view.getY();
            booleanRef.element = false;
            booleanRef2.element = setupDraggablePlayButton$isDownloadZone(webBrowserFragment, motionEvent.getX());
            if (booleanRef2.element) {
                ImageView imageView2 = webBrowserFragment.btnDownloadInFab;
                if (imageView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnDownloadInFab");
                } else {
                    imageView = imageView2;
                }
                imageView.setAlpha(0.55f);
            } else {
                View view3 = webBrowserFragment.layoutPlayInFab;
                if (view3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutPlayInFab");
                } else {
                    view2 = view3;
                }
                view2.setAlpha(0.7f);
            }
            return true;
        }
        if (actionMasked == 1) {
            setupDraggablePlayButton$resetPressAlpha(webBrowserFragment);
            if (!booleanRef.element) {
                if (booleanRef2.element && setupDraggablePlayButton$isDownloadZone(webBrowserFragment, motionEvent.getX())) {
                    webBrowserFragment.handleDownloadVideoClick();
                } else {
                    view.performClick();
                }
            }
            return true;
        }
        if (actionMasked != 2) {
            if (actionMasked != 3) {
                return false;
            }
            booleanRef.element = false;
            setupDraggablePlayButton$resetPressAlpha(webBrowserFragment);
            return true;
        }
        float rawX = motionEvent.getRawX() - floatRef.element;
        float rawY = motionEvent.getRawY() - floatRef2.element;
        if (!booleanRef.element && Math.hypot(rawX, rawY) > i) {
            booleanRef.element = true;
            setupDraggablePlayButton$resetPressAlpha(webBrowserFragment);
        }
        if (booleanRef.element) {
            ViewParent parent = view.getParent();
            View view4 = parent instanceof View ? (View) parent : null;
            if (view4 != null) {
                float fCoerceAtLeast = RangesKt.coerceAtLeast(view4.getWidth() - view.getWidth(), 0);
                float fCoerceAtLeast2 = RangesKt.coerceAtLeast(view4.getHeight() - view.getHeight(), 0);
                view.setX(RangesKt.coerceIn(floatRef3.element + rawX, 0.0f, fCoerceAtLeast));
                view.setY(RangesKt.coerceIn(floatRef4.element + rawY, 0.0f, fCoerceAtLeast2));
            }
        }
        return true;
    }

    static /* synthetic */ void addSniffedMedia$default(WebBrowserFragment webBrowserFragment, String str, Map map, String str2, int i, String str3, String str4, BrowserTab browserTab, int i2, Object obj) {
        if ((i2 & 8) != 0) {
            i = 0;
        }
        webBrowserFragment.addSniffedMedia(str, map, str2, i, (i2 & 16) != 0 ? "" : str3, (i2 & 32) != 0 ? "" : str4, (i2 & 64) != 0 ? null : browserTab);
    }

    /* JADX WARN: Code duplicated, block: B:115:0x0266  */
    /* JADX WARN: Code duplicated, block: B:117:0x026d  */
    /* JADX WARN: Code duplicated, block: B:121:0x0279  */
    /* JADX WARN: Code duplicated, block: B:126:0x0288  */
    /* JADX WARN: Code duplicated, block: B:128:0x02a2  */
    /* JADX WARN: Code duplicated, block: B:131:0x02b1  */
    /* JADX WARN: Code duplicated, block: B:140:0x02d4 A[Catch: all -> 0x030d, TryCatch #1 {all -> 0x030d, blocks: (B:138:0x02c3, B:140:0x02d4, B:143:0x02db, B:145:0x02e3, B:148:0x02ea, B:150:0x0308), top: B:276:0x02c3 }] */
    /* JADX WARN: Code duplicated, block: B:149:0x0307  */
    /* JADX WARN: Code duplicated, block: B:156:0x031e  */
    /* JADX WARN: Code duplicated, block: B:159:0x0323  */
    /* JADX WARN: Code duplicated, block: B:161:0x033f  */
    /* JADX WARN: Code duplicated, block: B:163:0x0345  */
    /* JADX WARN: Code duplicated, block: B:167:0x035a  */
    /* JADX WARN: Code duplicated, block: B:173:0x0372 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:174:0x0374  */
    /* JADX WARN: Code duplicated, block: B:177:0x0380  */
    /* JADX WARN: Code duplicated, block: B:179:0x0385  */
    /* JADX WARN: Code duplicated, block: B:180:0x0390  */
    /* JADX WARN: Code duplicated, block: B:183:0x0397 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:186:0x039c  */
    /* JADX WARN: Code duplicated, block: B:189:0x03ad  */
    /* JADX WARN: Code duplicated, block: B:190:0x03b2  */
    /* JADX WARN: Code duplicated, block: B:192:0x041f  */
    /* JADX WARN: Code duplicated, block: B:200:0x044c  */
    /* JADX WARN: Code duplicated, block: B:204:0x045b  */
    /* JADX WARN: Code duplicated, block: B:206:0x0463  */
    /* JADX WARN: Code duplicated, block: B:207:0x0468  */
    /* JADX WARN: Code duplicated, block: B:210:0x046e  */
    /* JADX WARN: Code duplicated, block: B:214:0x047b  */
    /* JADX WARN: Code duplicated, block: B:220:0x0485  */
    /* JADX WARN: Code duplicated, block: B:224:0x04b0  */
    /* JADX WARN: Code duplicated, block: B:227:0x04ce  */
    /* JADX WARN: Code duplicated, block: B:234:0x04ef  */
    /* JADX WARN: Code duplicated, block: B:237:0x04f9  */
    /* JADX WARN: Code duplicated, block: B:239:0x0521  */
    /* JADX WARN: Code duplicated, block: B:241:0x0530  */
    /* JADX WARN: Code duplicated, block: B:242:0x0533  */
    /* JADX WARN: Code duplicated, block: B:244:0x058e  */
    /* JADX WARN: Code duplicated, block: B:248:0x05ab  */
    /* JADX WARN: Code duplicated, block: B:250:0x05bb  */
    /* JADX WARN: Code duplicated, block: B:254:0x05cf  */
    /* JADX WARN: Code duplicated, block: B:258:0x05ec  */
    /* JADX WARN: Code duplicated, block: B:259:0x05f1  */
    /* JADX WARN: Code duplicated, block: B:261:0x05f4  */
    /* JADX WARN: Code duplicated, block: B:268:0x0621  */
    /* JADX WARN: Code duplicated, block: B:271:0x0626  */
    /* JADX WARN: Code duplicated, block: B:285:0x036d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:288:0x0480 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:289:0x047e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:292:? A[LOOP:2: B:202:0x0455->B:292:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:295:0x0595 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:297:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:299:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:301:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x01de  */
    /* JADX WARN: Code duplicated, block: B:87:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:88:0x01e9  */
    /* JADX WARN: Instruction removed from duplicated block: B:159:0x0323, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:190:0x03b2, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:237:0x04f9, please report this as an issue */
    private final void addSniffedMedia(String url, Map<String, String> headers, String source, int durationSec, String resolution, String detectedFormat, BrowserTab targetTab) {
        BrowserTab browserTab;
        Object objM11376constructorimpl;
        String str;
        String str2;
        CharSequence charSequence;
        String str3;
        String upperCase;
        boolean zIsTrustedResolverOrConfigSource;
        boolean z;
        String str4;
        CharSequence charSequence2;
        boolean z2;
        boolean z3;
        char c;
        char c2;
        boolean z4;
        String str5;
        String str6;
        Object objM11376constructorimpl2;
        String str7;
        String str8;
        String scheme;
        String str9;
        String host;
        Map<String, String> map;
        Iterator<T> it;
        Object next;
        SniffedMedia sniffedMedia;
        BrowserTab browserTab2;
        SniffedMedia sniffedMedia2;
        String str10;
        String str11;
        Map<String, String> map2;
        Object objM11376constructorimpl3;
        Object obj;
        Uri uri;
        Iterator<T> it2;
        Pair<String, String> pair;
        String str12;
        Map<String, String> map3;
        Object obj2;
        Object objM11376constructorimpl4;
        Object obj3;
        LifecycleCoroutineScope lifecycleScope;
        String str13;
        String strComponent1;
        String strComponent2;
        int size;
        int i;
        IframeVideoExtractor.ExtractedSubtitle extractedSubtitle;
        Object objM11376constructorimpl5;
        String str14;
        String str15;
        Map<String, String> map4;
        String str16;
        String host2;
        String str17;
        String queryParameter;
        String str18;
        Pair<String, String> pair2;
        boolean z5;
        boolean z6;
        Map<String, String> mutableMap = headers;
        if (targetTab == null) {
            BrowserTab currentTab = getCurrentTab();
            if (currentTab == null) {
                return;
            } else {
                browserTab = currentTab;
            }
        } else {
            browserTab = targetTab;
        }
        final String strSanitizeAndNormalizeMediaUrl = UnifiedNetworkInterceptor.INSTANCE.sanitizeAndNormalizeMediaUrl(url);
        if (strSanitizeAndNormalizeMediaUrl == null) {
            return;
        }
        UnifiedNetworkInterceptor unifiedNetworkInterceptor = UnifiedNetworkInterceptor.INSTANCE;
        CopyOnWriteArrayList<SniffedMedia> sniffedVideos = browserTab.getSniffedVideos();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(sniffedVideos, 10));
        Iterator<T> it3 = sniffedVideos.iterator();
        while (it3.hasNext()) {
            arrayList.add(((SniffedMedia) it3.next()).getUrl());
        }
        if (unifiedNetworkInterceptor.isTruncatedPrefixOfExisting(strSanitizeAndNormalizeMediaUrl, arrayList)) {
            Log.d(this.TAG, "🚫 [GeckoBrowser] Kesik/tokensiz kopya akış elendi: " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 120));
            return;
        }
        CollectionsKt.removeAll((List) browserTab.getSniffedVideos(), new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda39
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj4) {
                return Boolean.valueOf(WebBrowserFragment.addSniffedMedia$lambda$1(strSanitizeAndNormalizeMediaUrl, (WebBrowserFragment.SniffedMedia) obj4));
            }
        });
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            String host3 = Uri.parse(strSanitizeAndNormalizeMediaUrl).getHost();
            if (host3 == null) {
                host3 = "";
            }
            objM11376constructorimpl = Result.m11376constructorimpl(host3);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        String str19 = (String) objM11376constructorimpl;
        String lowerCase = strSanitizeAndNormalizeMediaUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.isBlank(detectedFormat)) {
            String str20 = lowerCase;
            str = "toLowerCase(...)";
            str2 = str19;
            charSequence = "/mm/";
            if (StringsKt.contains$default((CharSequence) str20, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "/hls/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "m.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "/mh/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str20, charSequence, false, 2, (Object) null)) {
                str3 = "HLS";
            } else if (StringsKt.contains$default((CharSequence) str20, (CharSequence) ".mpd", false, 2, (Object) null)) {
                str3 = "DASH";
            } else if (StringsKt.contains$default((CharSequence) str20, (CharSequence) ".mp4", false, 2, (Object) null)) {
                upperCase = "MP4";
            } else if (StringsKt.contains$default((CharSequence) str20, (CharSequence) ".webm", false, 2, (Object) null)) {
                upperCase = "WEBM";
            } else {
                upperCase = StringsKt.contains$default((CharSequence) str20, (CharSequence) ".mkv", false, 2, (Object) null) ? "MKV" : "Video";
            }
            zIsTrustedResolverOrConfigSource = UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(source);
            if (isAdOrPreviewMediaUrl(lowerCase) && (1 > durationSec || durationSec >= 300)) {
                String str21 = lowerCase;
                z = zIsTrustedResolverOrConfigSource;
                str4 = lowerCase;
                charSequence2 = "stream_a";
                if (!StringsKt.contains$default((CharSequence) str21, (CharSequence) "stream_a", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str21, (CharSequence) "/pl/mp4a/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str21, (CharSequence) "/aud/mp4a/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str21, (CharSequence) "/pl/aac/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str21, (CharSequence) "/pl/opus/", false, 2, (Object) null)) {
                    z2 = false;
                }
                if (!z2) {
                    if (z && durationSec < 300 && !Intrinsics.areEqual(str3, "HLS") && !Intrinsics.areEqual(str3, "DASH")) {
                        String str22 = str4;
                        z3 = false;
                        c = 2;
                        if (StringsKt.contains$default((CharSequence) str22, (CharSequence) "master", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str22, (CharSequence) "playlist", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str22, (CharSequence) "index.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str22, (CharSequence) "/mh/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str22, charSequence, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str22, (CharSequence) "rapidvid", false, 2, (Object) null) || Intrinsics.areEqual(source, "pornhub_scan") || StringsKt.contains$default((CharSequence) source, (CharSequence) "script", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str22, (CharSequence) "stream.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str22, charSequence2, false, 2, (Object) null))) {
                        }
                        if (z || !mutableMap.containsKey(HttpHeaders.REFERER) || !mutableMap.containsKey(HttpHeaders.ORIGIN)) {
                            mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                            str5 = mutableMap.get(HttpHeaders.REFERER);
                            if (str5 == null) {
                                str5 = "";
                            }
                            String detectedPlayerIframeUrl = browserTab.getDetectedPlayerIframeUrl();
                            if (!StringsKt.isBlank(str5) && (str6 = detectedPlayerIframeUrl) != null && !StringsKt.isBlank(str6) && Intrinsics.areEqual(str5, detectedPlayerIframeUrl)) {
                                try {
                                    Result.Companion companion3 = Result.INSTANCE;
                                    WebBrowserFragment webBrowserFragment2 = this;
                                    Uri uri2 = Uri.parse(str5);
                                    scheme = uri2.getScheme();
                                    if (scheme != null || StringsKt.isBlank(scheme) || (host = uri2.getHost()) == null || StringsKt.isBlank(host)) {
                                        str9 = null;
                                    } else {
                                        str9 = uri2.getScheme() + "://" + uri2.getHost();
                                    }
                                    objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                                } catch (Throwable th2) {
                                    Result.Companion companion4 = Result.INSTANCE;
                                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                }
                                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                    objM11376constructorimpl2 = null;
                                }
                                str7 = (String) objM11376constructorimpl2;
                                if (str7 != null) {
                                    mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                                    str8 = mutableMap.get(HttpHeaders.ORIGIN);
                                    if (str8 != null || StringsKt.isBlank(str8)) {
                                        mutableMap.put(HttpHeaders.ORIGIN, str7);
                                    }
                                }
                            }
                        }
                        map = mutableMap;
                        it = browserTab.getSniffedVideos().iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
                        sniffedMedia = (SniffedMedia) next;
                        if (sniffedMedia != null) {
                            if (durationSec > 0) {
                                sniffedMedia.setDurationSec(durationSec);
                            }
                            if (!StringsKt.isBlank(resolution)) {
                                sniffedMedia.setResolution(resolution);
                            }
                            if (z) {
                                sniffedMedia.setHeaders(map);
                                sniffedMedia.setSource(source);
                                z5 = true;
                                sniffedMedia.setValidated(true);
                            } else {
                                z5 = true;
                            }
                            if (!sniffedMedia.isLikelyMainContent() || z4) {
                                z6 = z5;
                            } else {
                                z6 = z3;
                            }
                            sniffedMedia.setLikelyMainContent(z6);
                            sniffedMedia.setAdOrPreview(z2);
                            if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                                updatePlayButtonState();
                                return;
                            }
                            return;
                        }
                        browserTab2 = browserTab;
                        str10 = str;
                        str11 = str2;
                        map2 = map;
                        sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
                        Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
                        browserTab2.getSniffedVideos().add(sniffedMedia2);
                        if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                            updatePlayButtonState();
                        }
                        List<String> gateParamKeys = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
                        try {
                            Result.Companion companion5 = Result.INSTANCE;
                            WebBrowserFragment webBrowserFragment3 = this;
                            objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
                            while (true) {
                                if (!it2.hasNext()) {
                                    pair = null;
                                    break;
                                }
                                str17 = (String) it2.next();
                                if (uri != null) {
                                    queryParameter = uri.getQueryParameter(str17);
                                } else {
                                    queryParameter = null;
                                }
                                str18 = queryParameter;
                                if (str18 != null || StringsKt.isBlank(str18)) {
                                    pair2 = null;
                                } else {
                                    pair2 = new Pair<>(str17, queryParameter);
                                }
                                if (pair2 != null) {
                                    pair = pair2;
                                    break;
                                }
                            }
                        } catch (Throwable th3) {
                            Result.Companion companion6 = Result.INSTANCE;
                            objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                        }
                        obj = objM11376constructorimpl3;
                        if (Result.m11382isFailureimpl(obj)) {
                            obj = null;
                        }
                        uri = (Uri) obj;
                        it2 = gateParamKeys.iterator();
                        if (pair != null && !StringsKt.isBlank(str11)) {
                            gateTokenByHost.put(str11, pair);
                            strComponent1 = pair.component1();
                            strComponent2 = pair.component2();
                            size = browserTab2.getSniffedSubtitles().size();
                            i = 0;
                            while (i < size) {
                                extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                                try {
                                    Result.Companion companion7 = Result.INSTANCE;
                                    WebBrowserFragment webBrowserFragment4 = this;
                                    host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                                    if (host2 == null) {
                                        host2 = "";
                                    }
                                    String lowerCase2 = host2.toLowerCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase2, str10);
                                    objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase2);
                                } catch (Throwable th4) {
                                    Result.Companion companion8 = Result.INSTANCE;
                                    objM11376constructorimpl5 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
                                }
                                if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                                    objM11376constructorimpl5 = "";
                                }
                                if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                                    str14 = str10;
                                    str15 = strSanitizeAndNormalizeMediaUrl;
                                    map4 = map2;
                                    if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                                        if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                                            str16 = "&";
                                        } else {
                                            str16 = "?";
                                        }
                                        String str23 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                                        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles = browserTab2.getSniffedSubtitles();
                                        Intrinsics.checkNotNull(extractedSubtitle);
                                        sniffedSubtitles.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str23, null, null, 6, null));
                                        Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str23);
                                    }
                                } else {
                                    str14 = str10;
                                    str15 = strSanitizeAndNormalizeMediaUrl;
                                    map4 = map2;
                                }
                                i++;
                                map2 = map4;
                                strSanitizeAndNormalizeMediaUrl = str15;
                                str10 = str14;
                            }
                        }
                        str12 = strSanitizeAndNormalizeMediaUrl;
                        map3 = map2;
                        if (isPassiveUnverifiedGuess(sniffedMedia2)) {
                            obj2 = null;
                        } else {
                            str13 = str4;
                            obj2 = null;
                            if ((!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str13, (CharSequence) "playlist.txt", false, 2, (Object) null)) && StringsKt.contains$default((CharSequence) str12, (CharSequence) "?", false, 2, (Object) null)) {
                                sniffedMedia2.setValidated(true);
                                sniffedMedia2.setLikelyMainContent(true);
                                if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                                    updatePlayButtonState();
                                    return;
                                }
                                return;
                            }
                        }
                        if (z) {
                        }
                        long pageSessionId = browserTab2.getPageSessionId();
                        try {
                            Result.Companion companion9 = Result.INSTANCE;
                            WebBrowserFragment webBrowserFragment5 = this;
                            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
                            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                            objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
                        } catch (Throwable th5) {
                            Result.Companion companion10 = Result.INSTANCE;
                            objM11376constructorimpl4 = Result.m11376constructorimpl(ResultKt.createFailure(th5));
                        }
                        obj3 = objM11376constructorimpl4;
                        if (Result.m11382isFailureimpl(obj3)) {
                            obj3 = obj2;
                        }
                        lifecycleScope = (LifecycleCoroutineScope) obj3;
                        if (lifecycleScope == null) {
                            lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
                        }
                        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId, sniffedMedia2, null), 2, null);
                    }
                    z3 = false;
                    c = 2;
                    c2 = c;
                    z4 = true;
                    if (z) {
                        mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                        str5 = mutableMap.get(HttpHeaders.REFERER);
                        if (str5 == null) {
                            str5 = "";
                        }
                        String detectedPlayerIframeUrl2 = browserTab.getDetectedPlayerIframeUrl();
                        if (!StringsKt.isBlank(str5)) {
                            Result.Companion companion11 = Result.INSTANCE;
                            WebBrowserFragment webBrowserFragment6 = this;
                            Uri uri3 = Uri.parse(str5);
                            scheme = uri3.getScheme();
                            if (scheme != null) {
                                str9 = null;
                            } else {
                                str9 = null;
                            }
                            objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                objM11376constructorimpl2 = null;
                            }
                            str7 = (String) objM11376constructorimpl2;
                            if (str7 != null) {
                                mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                                str8 = mutableMap.get(HttpHeaders.ORIGIN);
                                if (str8 != null) {
                                    mutableMap.put(HttpHeaders.ORIGIN, str7);
                                } else {
                                    mutableMap.put(HttpHeaders.ORIGIN, str7);
                                }
                            }
                        }
                    } else {
                        mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                        str5 = mutableMap.get(HttpHeaders.REFERER);
                        if (str5 == null) {
                            str5 = "";
                        }
                        String detectedPlayerIframeUrl3 = browserTab.getDetectedPlayerIframeUrl();
                        if (!StringsKt.isBlank(str5)) {
                            Result.Companion companion12 = Result.INSTANCE;
                            WebBrowserFragment webBrowserFragment7 = this;
                            Uri uri4 = Uri.parse(str5);
                            scheme = uri4.getScheme();
                            if (scheme != null) {
                                str9 = null;
                            } else {
                                str9 = null;
                            }
                            objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                objM11376constructorimpl2 = null;
                            }
                            str7 = (String) objM11376constructorimpl2;
                            if (str7 != null) {
                                mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                                str8 = mutableMap.get(HttpHeaders.ORIGIN);
                                if (str8 != null) {
                                    mutableMap.put(HttpHeaders.ORIGIN, str7);
                                } else {
                                    mutableMap.put(HttpHeaders.ORIGIN, str7);
                                }
                            }
                        }
                    }
                    map = mutableMap;
                    it = browserTab.getSniffedVideos().iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
                    sniffedMedia = (SniffedMedia) next;
                    if (sniffedMedia != null) {
                        if (durationSec > 0) {
                            sniffedMedia.setDurationSec(durationSec);
                        }
                        if (!StringsKt.isBlank(resolution)) {
                            sniffedMedia.setResolution(resolution);
                        }
                        if (z) {
                            sniffedMedia.setHeaders(map);
                            sniffedMedia.setSource(source);
                            z5 = true;
                            sniffedMedia.setValidated(true);
                        } else {
                            z5 = true;
                        }
                        if (sniffedMedia.isLikelyMainContent()) {
                            z6 = z5;
                        } else {
                            z6 = z5;
                        }
                        sniffedMedia.setLikelyMainContent(z6);
                        sniffedMedia.setAdOrPreview(z2);
                        if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                            updatePlayButtonState();
                            return;
                        }
                        return;
                    }
                    browserTab2 = browserTab;
                    str10 = str;
                    str11 = str2;
                    map2 = map;
                    sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
                    Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
                    browserTab2.getSniffedVideos().add(sniffedMedia2);
                    if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                        updatePlayButtonState();
                    }
                    List<String> gateParamKeys2 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
                    Result.Companion companion13 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment8 = this;
                    objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
                    obj = objM11376constructorimpl3;
                    if (Result.m11382isFailureimpl(obj)) {
                        obj = null;
                    }
                    uri = (Uri) obj;
                    it2 = gateParamKeys2.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            pair = null;
                            break;
                        }
                        str17 = (String) it2.next();
                        if (uri != null) {
                            queryParameter = uri.getQueryParameter(str17);
                        } else {
                            queryParameter = null;
                        }
                        str18 = queryParameter;
                        if (str18 != null) {
                            pair2 = null;
                        } else {
                            pair2 = null;
                        }
                        if (pair2 != null) {
                            pair = pair2;
                            break;
                        }
                    }
                    if (pair != null) {
                        gateTokenByHost.put(str11, pair);
                        strComponent1 = pair.component1();
                        strComponent2 = pair.component2();
                        size = browserTab2.getSniffedSubtitles().size();
                        i = 0;
                        while (i < size) {
                            extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                            Result.Companion companion14 = Result.INSTANCE;
                            WebBrowserFragment webBrowserFragment9 = this;
                            host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                            if (host2 == null) {
                                host2 = "";
                            }
                            String lowerCase3 = host2.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase3, str10);
                            objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase3);
                            if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                                objM11376constructorimpl5 = "";
                            }
                            if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                                str14 = str10;
                                str15 = strSanitizeAndNormalizeMediaUrl;
                                map4 = map2;
                                if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                                    if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                                        str16 = "&";
                                    } else {
                                        str16 = "?";
                                    }
                                    String str24 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                                    CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles2 = browserTab2.getSniffedSubtitles();
                                    Intrinsics.checkNotNull(extractedSubtitle);
                                    sniffedSubtitles2.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str24, null, null, 6, null));
                                    Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str24);
                                }
                            } else {
                                str14 = str10;
                                str15 = strSanitizeAndNormalizeMediaUrl;
                                map4 = map2;
                            }
                            i++;
                            map2 = map4;
                            strSanitizeAndNormalizeMediaUrl = str15;
                            str10 = str14;
                        }
                    }
                    str12 = strSanitizeAndNormalizeMediaUrl;
                    map3 = map2;
                    if (isPassiveUnverifiedGuess(sniffedMedia2)) {
                        str13 = str4;
                        obj2 = null;
                        if (!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null)) {
                            sniffedMedia2.setValidated(true);
                            sniffedMedia2.setLikelyMainContent(true);
                            if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                                updatePlayButtonState();
                                return;
                            }
                            return;
                        }
                        sniffedMedia2.setValidated(true);
                        sniffedMedia2.setLikelyMainContent(true);
                        if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                            updatePlayButtonState();
                            return;
                        }
                        return;
                    }
                    obj2 = null;
                    if (z) {
                        long pageSessionId2 = browserTab2.getPageSessionId();
                        Result.Companion companion15 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment10 = this;
                        LifecycleOwner viewLifecycleOwner2 = getViewLifecycleOwner();
                        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner2, "getViewLifecycleOwner(...)");
                        objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner2));
                        obj3 = objM11376constructorimpl4;
                        if (Result.m11382isFailureimpl(obj3)) {
                            obj3 = obj2;
                        }
                        lifecycleScope = (LifecycleCoroutineScope) obj3;
                        if (lifecycleScope == null) {
                            lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
                        }
                        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId2, sniffedMedia2, null), 2, null);
                    }
                }
                z3 = false;
                c = 2;
                c2 = c;
                z4 = z3;
                if (z) {
                    mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                    str5 = mutableMap.get(HttpHeaders.REFERER);
                    if (str5 == null) {
                        str5 = "";
                    }
                    String detectedPlayerIframeUrl4 = browserTab.getDetectedPlayerIframeUrl();
                    if (!StringsKt.isBlank(str5)) {
                        Result.Companion companion16 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment11 = this;
                        Uri uri5 = Uri.parse(str5);
                        scheme = uri5.getScheme();
                        if (scheme != null) {
                            str9 = null;
                        } else {
                            str9 = null;
                        }
                        objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                            objM11376constructorimpl2 = null;
                        }
                        str7 = (String) objM11376constructorimpl2;
                        if (str7 != null) {
                            mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                            str8 = mutableMap.get(HttpHeaders.ORIGIN);
                            if (str8 != null) {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            } else {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            }
                        }
                    }
                } else {
                    mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                    str5 = mutableMap.get(HttpHeaders.REFERER);
                    if (str5 == null) {
                        str5 = "";
                    }
                    String detectedPlayerIframeUrl5 = browserTab.getDetectedPlayerIframeUrl();
                    if (!StringsKt.isBlank(str5)) {
                        Result.Companion companion17 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment12 = this;
                        Uri uri6 = Uri.parse(str5);
                        scheme = uri6.getScheme();
                        if (scheme != null) {
                            str9 = null;
                        } else {
                            str9 = null;
                        }
                        objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                            objM11376constructorimpl2 = null;
                        }
                        str7 = (String) objM11376constructorimpl2;
                        if (str7 != null) {
                            mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                            str8 = mutableMap.get(HttpHeaders.ORIGIN);
                            if (str8 != null) {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            } else {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            }
                        }
                    }
                }
                map = mutableMap;
                it = browserTab.getSniffedVideos().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
                sniffedMedia = (SniffedMedia) next;
                if (sniffedMedia != null) {
                    if (durationSec > 0) {
                        sniffedMedia.setDurationSec(durationSec);
                    }
                    if (!StringsKt.isBlank(resolution)) {
                        sniffedMedia.setResolution(resolution);
                    }
                    if (z) {
                        sniffedMedia.setHeaders(map);
                        sniffedMedia.setSource(source);
                        z5 = true;
                        sniffedMedia.setValidated(true);
                    } else {
                        z5 = true;
                    }
                    if (sniffedMedia.isLikelyMainContent()) {
                        z6 = z5;
                    } else {
                        z6 = z5;
                    }
                    sniffedMedia.setLikelyMainContent(z6);
                    sniffedMedia.setAdOrPreview(z2);
                    if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                        updatePlayButtonState();
                        return;
                    }
                    return;
                }
                browserTab2 = browserTab;
                str10 = str;
                str11 = str2;
                map2 = map;
                sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
                Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
                browserTab2.getSniffedVideos().add(sniffedMedia2);
                if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                    updatePlayButtonState();
                }
                List<String> gateParamKeys3 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
                Result.Companion companion18 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment13 = this;
                objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
                obj = objM11376constructorimpl3;
                if (Result.m11382isFailureimpl(obj)) {
                    obj = null;
                }
                uri = (Uri) obj;
                it2 = gateParamKeys3.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        pair = null;
                        break;
                    }
                    str17 = (String) it2.next();
                    if (uri != null) {
                        queryParameter = uri.getQueryParameter(str17);
                    } else {
                        queryParameter = null;
                    }
                    str18 = queryParameter;
                    if (str18 != null) {
                        pair2 = null;
                    } else {
                        pair2 = null;
                    }
                    if (pair2 != null) {
                        pair = pair2;
                        break;
                    }
                }
                if (pair != null) {
                    gateTokenByHost.put(str11, pair);
                    strComponent1 = pair.component1();
                    strComponent2 = pair.component2();
                    size = browserTab2.getSniffedSubtitles().size();
                    i = 0;
                    while (i < size) {
                        extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                        Result.Companion companion19 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment14 = this;
                        host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                        if (host2 == null) {
                            host2 = "";
                        }
                        String lowerCase4 = host2.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase4, str10);
                        objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase4);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                            objM11376constructorimpl5 = "";
                        }
                        if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                            str14 = str10;
                            str15 = strSanitizeAndNormalizeMediaUrl;
                            map4 = map2;
                            if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                                if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                                    str16 = "&";
                                } else {
                                    str16 = "?";
                                }
                                String str25 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                                CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles3 = browserTab2.getSniffedSubtitles();
                                Intrinsics.checkNotNull(extractedSubtitle);
                                sniffedSubtitles3.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str25, null, null, 6, null));
                                Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str25);
                            }
                        } else {
                            str14 = str10;
                            str15 = strSanitizeAndNormalizeMediaUrl;
                            map4 = map2;
                        }
                        i++;
                        map2 = map4;
                        strSanitizeAndNormalizeMediaUrl = str15;
                        str10 = str14;
                    }
                }
                str12 = strSanitizeAndNormalizeMediaUrl;
                map3 = map2;
                if (isPassiveUnverifiedGuess(sniffedMedia2)) {
                    str13 = str4;
                    obj2 = null;
                    if (!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null)) {
                        sniffedMedia2.setValidated(true);
                        sniffedMedia2.setLikelyMainContent(true);
                        if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                            updatePlayButtonState();
                            return;
                        }
                        return;
                    }
                    sniffedMedia2.setValidated(true);
                    sniffedMedia2.setLikelyMainContent(true);
                    if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                        updatePlayButtonState();
                        return;
                    }
                    return;
                }
                obj2 = null;
                if (z) {
                    long pageSessionId3 = browserTab2.getPageSessionId();
                    Result.Companion companion110 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment15 = this;
                    LifecycleOwner viewLifecycleOwner3 = getViewLifecycleOwner();
                    Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner3, "getViewLifecycleOwner(...)");
                    objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner3));
                    obj3 = objM11376constructorimpl4;
                    if (Result.m11382isFailureimpl(obj3)) {
                        obj3 = obj2;
                    }
                    lifecycleScope = (LifecycleCoroutineScope) obj3;
                    if (lifecycleScope == null) {
                        lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
                    }
                    BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId3, sniffedMedia2, null), 2, null);
                }
            }
            z = zIsTrustedResolverOrConfigSource;
            str4 = lowerCase;
            charSequence2 = "stream_a";
            z2 = true;
            if (!z2) {
                if (z) {
                    z3 = false;
                    c = 2;
                } else {
                    z3 = false;
                    c = 2;
                }
                c2 = c;
                z4 = true;
                if (z) {
                    mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                    str5 = mutableMap.get(HttpHeaders.REFERER);
                    if (str5 == null) {
                        str5 = "";
                    }
                    String detectedPlayerIframeUrl6 = browserTab.getDetectedPlayerIframeUrl();
                    if (!StringsKt.isBlank(str5)) {
                        Result.Companion companion111 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment16 = this;
                        Uri uri7 = Uri.parse(str5);
                        scheme = uri7.getScheme();
                        if (scheme != null) {
                            str9 = null;
                        } else {
                            str9 = null;
                        }
                        objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                            objM11376constructorimpl2 = null;
                        }
                        str7 = (String) objM11376constructorimpl2;
                        if (str7 != null) {
                            mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                            str8 = mutableMap.get(HttpHeaders.ORIGIN);
                            if (str8 != null) {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            } else {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            }
                        }
                    }
                } else {
                    mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                    str5 = mutableMap.get(HttpHeaders.REFERER);
                    if (str5 == null) {
                        str5 = "";
                    }
                    String detectedPlayerIframeUrl7 = browserTab.getDetectedPlayerIframeUrl();
                    if (!StringsKt.isBlank(str5)) {
                        Result.Companion companion112 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment17 = this;
                        Uri uri8 = Uri.parse(str5);
                        scheme = uri8.getScheme();
                        if (scheme != null) {
                            str9 = null;
                        } else {
                            str9 = null;
                        }
                        objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                            objM11376constructorimpl2 = null;
                        }
                        str7 = (String) objM11376constructorimpl2;
                        if (str7 != null) {
                            mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                            str8 = mutableMap.get(HttpHeaders.ORIGIN);
                            if (str8 != null) {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            } else {
                                mutableMap.put(HttpHeaders.ORIGIN, str7);
                            }
                        }
                    }
                }
                map = mutableMap;
                it = browserTab.getSniffedVideos().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
                sniffedMedia = (SniffedMedia) next;
                if (sniffedMedia != null) {
                    if (durationSec > 0) {
                        sniffedMedia.setDurationSec(durationSec);
                    }
                    if (!StringsKt.isBlank(resolution)) {
                        sniffedMedia.setResolution(resolution);
                    }
                    if (z) {
                        sniffedMedia.setHeaders(map);
                        sniffedMedia.setSource(source);
                        z5 = true;
                        sniffedMedia.setValidated(true);
                    } else {
                        z5 = true;
                    }
                    if (sniffedMedia.isLikelyMainContent()) {
                        z6 = z5;
                    } else {
                        z6 = z5;
                    }
                    sniffedMedia.setLikelyMainContent(z6);
                    sniffedMedia.setAdOrPreview(z2);
                    if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                        updatePlayButtonState();
                        return;
                    }
                    return;
                }
                browserTab2 = browserTab;
                str10 = str;
                str11 = str2;
                map2 = map;
                sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
                Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
                browserTab2.getSniffedVideos().add(sniffedMedia2);
                if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                    updatePlayButtonState();
                }
                List<String> gateParamKeys4 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
                Result.Companion companion113 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment18 = this;
                objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
                obj = objM11376constructorimpl3;
                if (Result.m11382isFailureimpl(obj)) {
                    obj = null;
                }
                uri = (Uri) obj;
                it2 = gateParamKeys4.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        pair = null;
                        break;
                    }
                    str17 = (String) it2.next();
                    if (uri != null) {
                        queryParameter = uri.getQueryParameter(str17);
                    } else {
                        queryParameter = null;
                    }
                    str18 = queryParameter;
                    if (str18 != null) {
                        pair2 = null;
                    } else {
                        pair2 = null;
                    }
                    if (pair2 != null) {
                        pair = pair2;
                        break;
                    }
                }
                if (pair != null) {
                    gateTokenByHost.put(str11, pair);
                    strComponent1 = pair.component1();
                    strComponent2 = pair.component2();
                    size = browserTab2.getSniffedSubtitles().size();
                    i = 0;
                    while (i < size) {
                        extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                        Result.Companion companion114 = Result.INSTANCE;
                        WebBrowserFragment webBrowserFragment19 = this;
                        host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                        if (host2 == null) {
                            host2 = "";
                        }
                        String lowerCase5 = host2.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase5, str10);
                        objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase5);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                            objM11376constructorimpl5 = "";
                        }
                        if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                            str14 = str10;
                            str15 = strSanitizeAndNormalizeMediaUrl;
                            map4 = map2;
                            if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                                if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                                    str16 = "&";
                                } else {
                                    str16 = "?";
                                }
                                String str26 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                                CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles4 = browserTab2.getSniffedSubtitles();
                                Intrinsics.checkNotNull(extractedSubtitle);
                                sniffedSubtitles4.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str26, null, null, 6, null));
                                Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str26);
                            }
                        } else {
                            str14 = str10;
                            str15 = strSanitizeAndNormalizeMediaUrl;
                            map4 = map2;
                        }
                        i++;
                        map2 = map4;
                        strSanitizeAndNormalizeMediaUrl = str15;
                        str10 = str14;
                    }
                }
                str12 = strSanitizeAndNormalizeMediaUrl;
                map3 = map2;
                if (isPassiveUnverifiedGuess(sniffedMedia2)) {
                    str13 = str4;
                    obj2 = null;
                    if (!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null)) {
                        sniffedMedia2.setValidated(true);
                        sniffedMedia2.setLikelyMainContent(true);
                        if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                            updatePlayButtonState();
                            return;
                        }
                        return;
                    }
                    sniffedMedia2.setValidated(true);
                    sniffedMedia2.setLikelyMainContent(true);
                    if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                        updatePlayButtonState();
                        return;
                    }
                    return;
                }
                obj2 = null;
                if (z) {
                    long pageSessionId4 = browserTab2.getPageSessionId();
                    Result.Companion companion115 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment110 = this;
                    LifecycleOwner viewLifecycleOwner4 = getViewLifecycleOwner();
                    Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner4, "getViewLifecycleOwner(...)");
                    objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner4));
                    obj3 = objM11376constructorimpl4;
                    if (Result.m11382isFailureimpl(obj3)) {
                        obj3 = obj2;
                    }
                    lifecycleScope = (LifecycleCoroutineScope) obj3;
                    if (lifecycleScope == null) {
                        lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
                    }
                    BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId4, sniffedMedia2, null), 2, null);
                }
            }
            z3 = false;
            c = 2;
            c2 = c;
            z4 = z3;
            if (z) {
                mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                str5 = mutableMap.get(HttpHeaders.REFERER);
                if (str5 == null) {
                    str5 = "";
                }
                String detectedPlayerIframeUrl8 = browserTab.getDetectedPlayerIframeUrl();
                if (!StringsKt.isBlank(str5)) {
                    Result.Companion companion116 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment111 = this;
                    Uri uri9 = Uri.parse(str5);
                    scheme = uri9.getScheme();
                    if (scheme != null) {
                        str9 = null;
                    } else {
                        str9 = null;
                    }
                    objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                        objM11376constructorimpl2 = null;
                    }
                    str7 = (String) objM11376constructorimpl2;
                    if (str7 != null) {
                        mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                        str8 = mutableMap.get(HttpHeaders.ORIGIN);
                        if (str8 != null) {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        } else {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        }
                    }
                }
            } else {
                mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                str5 = mutableMap.get(HttpHeaders.REFERER);
                if (str5 == null) {
                    str5 = "";
                }
                String detectedPlayerIframeUrl9 = browserTab.getDetectedPlayerIframeUrl();
                if (!StringsKt.isBlank(str5)) {
                    Result.Companion companion117 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment112 = this;
                    Uri uri10 = Uri.parse(str5);
                    scheme = uri10.getScheme();
                    if (scheme != null) {
                        str9 = null;
                    } else {
                        str9 = null;
                    }
                    objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                        objM11376constructorimpl2 = null;
                    }
                    str7 = (String) objM11376constructorimpl2;
                    if (str7 != null) {
                        mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                        str8 = mutableMap.get(HttpHeaders.ORIGIN);
                        if (str8 != null) {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        } else {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        }
                    }
                }
            }
            map = mutableMap;
            it = browserTab.getSniffedVideos().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
            sniffedMedia = (SniffedMedia) next;
            if (sniffedMedia != null) {
                if (durationSec > 0) {
                    sniffedMedia.setDurationSec(durationSec);
                }
                if (!StringsKt.isBlank(resolution)) {
                    sniffedMedia.setResolution(resolution);
                }
                if (z) {
                    sniffedMedia.setHeaders(map);
                    sniffedMedia.setSource(source);
                    z5 = true;
                    sniffedMedia.setValidated(true);
                } else {
                    z5 = true;
                }
                if (sniffedMedia.isLikelyMainContent()) {
                    z6 = z5;
                } else {
                    z6 = z5;
                }
                sniffedMedia.setLikelyMainContent(z6);
                sniffedMedia.setAdOrPreview(z2);
                if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                    updatePlayButtonState();
                    return;
                }
                return;
            }
            browserTab2 = browserTab;
            str10 = str;
            str11 = str2;
            map2 = map;
            sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
            Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
            browserTab2.getSniffedVideos().add(sniffedMedia2);
            if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                updatePlayButtonState();
            }
            List<String> gateParamKeys5 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
            Result.Companion companion118 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment113 = this;
            objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
            obj = objM11376constructorimpl3;
            if (Result.m11382isFailureimpl(obj)) {
                obj = null;
            }
            uri = (Uri) obj;
            it2 = gateParamKeys5.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    pair = null;
                    break;
                }
                str17 = (String) it2.next();
                if (uri != null) {
                    queryParameter = uri.getQueryParameter(str17);
                } else {
                    queryParameter = null;
                }
                str18 = queryParameter;
                if (str18 != null) {
                    pair2 = null;
                } else {
                    pair2 = null;
                }
                if (pair2 != null) {
                    pair = pair2;
                    break;
                }
            }
            if (pair != null) {
                gateTokenByHost.put(str11, pair);
                strComponent1 = pair.component1();
                strComponent2 = pair.component2();
                size = browserTab2.getSniffedSubtitles().size();
                i = 0;
                while (i < size) {
                    extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                    Result.Companion companion119 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment114 = this;
                    host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                    if (host2 == null) {
                        host2 = "";
                    }
                    String lowerCase6 = host2.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase6, str10);
                    objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase6);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                        objM11376constructorimpl5 = "";
                    }
                    if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                        str14 = str10;
                        str15 = strSanitizeAndNormalizeMediaUrl;
                        map4 = map2;
                        if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                            if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                                str16 = "&";
                            } else {
                                str16 = "?";
                            }
                            String str27 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles5 = browserTab2.getSniffedSubtitles();
                            Intrinsics.checkNotNull(extractedSubtitle);
                            sniffedSubtitles5.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str27, null, null, 6, null));
                            Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str27);
                        }
                    } else {
                        str14 = str10;
                        str15 = strSanitizeAndNormalizeMediaUrl;
                        map4 = map2;
                    }
                    i++;
                    map2 = map4;
                    strSanitizeAndNormalizeMediaUrl = str15;
                    str10 = str14;
                }
            }
            str12 = strSanitizeAndNormalizeMediaUrl;
            map3 = map2;
            if (isPassiveUnverifiedGuess(sniffedMedia2)) {
                str13 = str4;
                obj2 = null;
                if (!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null)) {
                    sniffedMedia2.setValidated(true);
                    sniffedMedia2.setLikelyMainContent(true);
                    if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                        updatePlayButtonState();
                        return;
                    }
                    return;
                }
                sniffedMedia2.setValidated(true);
                sniffedMedia2.setLikelyMainContent(true);
                if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                    updatePlayButtonState();
                    return;
                }
                return;
            }
            obj2 = null;
            if (z) {
                long pageSessionId5 = browserTab2.getPageSessionId();
                Result.Companion companion1110 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment115 = this;
                LifecycleOwner viewLifecycleOwner5 = getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner5, "getViewLifecycleOwner(...)");
                objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner5));
                obj3 = objM11376constructorimpl4;
                if (Result.m11382isFailureimpl(obj3)) {
                    obj3 = obj2;
                }
                lifecycleScope = (LifecycleCoroutineScope) obj3;
                if (lifecycleScope == null) {
                    lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
                }
                BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId5, sniffedMedia2, null), 2, null);
            }
        }
        upperCase = detectedFormat.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        str = "toLowerCase(...)";
        str2 = str19;
        charSequence = "/mm/";
        str3 = upperCase;
        zIsTrustedResolverOrConfigSource = UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(source);
        if (isAdOrPreviewMediaUrl(lowerCase)) {
            z = zIsTrustedResolverOrConfigSource;
            str4 = lowerCase;
            charSequence2 = "stream_a";
            z2 = true;
        } else {
            z = zIsTrustedResolverOrConfigSource;
            str4 = lowerCase;
            charSequence2 = "stream_a";
            z2 = true;
        }
        if (!z2) {
            if (z) {
                z3 = false;
                c = 2;
            } else {
                z3 = false;
                c = 2;
            }
            c2 = c;
            z4 = true;
            if (z) {
                mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                str5 = mutableMap.get(HttpHeaders.REFERER);
                if (str5 == null) {
                    str5 = "";
                }
                String detectedPlayerIframeUrl10 = browserTab.getDetectedPlayerIframeUrl();
                if (!StringsKt.isBlank(str5)) {
                    Result.Companion companion1111 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment116 = this;
                    Uri uri11 = Uri.parse(str5);
                    scheme = uri11.getScheme();
                    if (scheme != null) {
                        str9 = null;
                    } else {
                        str9 = null;
                    }
                    objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                        objM11376constructorimpl2 = null;
                    }
                    str7 = (String) objM11376constructorimpl2;
                    if (str7 != null) {
                        mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                        str8 = mutableMap.get(HttpHeaders.ORIGIN);
                        if (str8 != null) {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        } else {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        }
                    }
                }
            } else {
                mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
                str5 = mutableMap.get(HttpHeaders.REFERER);
                if (str5 == null) {
                    str5 = "";
                }
                String detectedPlayerIframeUrl11 = browserTab.getDetectedPlayerIframeUrl();
                if (!StringsKt.isBlank(str5)) {
                    Result.Companion companion1112 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment117 = this;
                    Uri uri12 = Uri.parse(str5);
                    scheme = uri12.getScheme();
                    if (scheme != null) {
                        str9 = null;
                    } else {
                        str9 = null;
                    }
                    objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                        objM11376constructorimpl2 = null;
                    }
                    str7 = (String) objM11376constructorimpl2;
                    if (str7 != null) {
                        mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                        str8 = mutableMap.get(HttpHeaders.ORIGIN);
                        if (str8 != null) {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        } else {
                            mutableMap.put(HttpHeaders.ORIGIN, str7);
                        }
                    }
                }
            }
            map = mutableMap;
            it = browserTab.getSniffedVideos().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
            sniffedMedia = (SniffedMedia) next;
            if (sniffedMedia != null) {
                if (durationSec > 0) {
                    sniffedMedia.setDurationSec(durationSec);
                }
                if (!StringsKt.isBlank(resolution)) {
                    sniffedMedia.setResolution(resolution);
                }
                if (z) {
                    sniffedMedia.setHeaders(map);
                    sniffedMedia.setSource(source);
                    z5 = true;
                    sniffedMedia.setValidated(true);
                } else {
                    z5 = true;
                }
                if (sniffedMedia.isLikelyMainContent()) {
                    z6 = z5;
                } else {
                    z6 = z5;
                }
                sniffedMedia.setLikelyMainContent(z6);
                sniffedMedia.setAdOrPreview(z2);
                if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                    updatePlayButtonState();
                    return;
                }
                return;
            }
            browserTab2 = browserTab;
            str10 = str;
            str11 = str2;
            map2 = map;
            sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
            Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
            browserTab2.getSniffedVideos().add(sniffedMedia2);
            if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                updatePlayButtonState();
            }
            List<String> gateParamKeys6 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
            Result.Companion companion1113 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment118 = this;
            objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
            obj = objM11376constructorimpl3;
            if (Result.m11382isFailureimpl(obj)) {
                obj = null;
            }
            uri = (Uri) obj;
            it2 = gateParamKeys6.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    pair = null;
                    break;
                }
                str17 = (String) it2.next();
                if (uri != null) {
                    queryParameter = uri.getQueryParameter(str17);
                } else {
                    queryParameter = null;
                }
                str18 = queryParameter;
                if (str18 != null) {
                    pair2 = null;
                } else {
                    pair2 = null;
                }
                if (pair2 != null) {
                    pair = pair2;
                    break;
                }
            }
            if (pair != null) {
                gateTokenByHost.put(str11, pair);
                strComponent1 = pair.component1();
                strComponent2 = pair.component2();
                size = browserTab2.getSniffedSubtitles().size();
                i = 0;
                while (i < size) {
                    extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                    Result.Companion companion1114 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment119 = this;
                    host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                    if (host2 == null) {
                        host2 = "";
                    }
                    String lowerCase7 = host2.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase7, str10);
                    objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase7);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                        objM11376constructorimpl5 = "";
                    }
                    if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                        str14 = str10;
                        str15 = strSanitizeAndNormalizeMediaUrl;
                        map4 = map2;
                        if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                            if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                                str16 = "&";
                            } else {
                                str16 = "?";
                            }
                            String str28 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles6 = browserTab2.getSniffedSubtitles();
                            Intrinsics.checkNotNull(extractedSubtitle);
                            sniffedSubtitles6.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str28, null, null, 6, null));
                            Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str28);
                        }
                    } else {
                        str14 = str10;
                        str15 = strSanitizeAndNormalizeMediaUrl;
                        map4 = map2;
                    }
                    i++;
                    map2 = map4;
                    strSanitizeAndNormalizeMediaUrl = str15;
                    str10 = str14;
                }
            }
            str12 = strSanitizeAndNormalizeMediaUrl;
            map3 = map2;
            if (isPassiveUnverifiedGuess(sniffedMedia2)) {
                str13 = str4;
                obj2 = null;
                if (!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null)) {
                    sniffedMedia2.setValidated(true);
                    sniffedMedia2.setLikelyMainContent(true);
                    if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                        updatePlayButtonState();
                        return;
                    }
                    return;
                }
                sniffedMedia2.setValidated(true);
                sniffedMedia2.setLikelyMainContent(true);
                if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                    updatePlayButtonState();
                    return;
                }
                return;
            }
            obj2 = null;
            if (z) {
                long pageSessionId6 = browserTab2.getPageSessionId();
                Result.Companion companion1115 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment1110 = this;
                LifecycleOwner viewLifecycleOwner6 = getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner6, "getViewLifecycleOwner(...)");
                objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner6));
                obj3 = objM11376constructorimpl4;
                if (Result.m11382isFailureimpl(obj3)) {
                    obj3 = obj2;
                }
                lifecycleScope = (LifecycleCoroutineScope) obj3;
                if (lifecycleScope == null) {
                    lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
                }
                BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId6, sniffedMedia2, null), 2, null);
            }
        }
        z3 = false;
        c = 2;
        c2 = c;
        z4 = z3;
        if (z) {
            mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
            str5 = mutableMap.get(HttpHeaders.REFERER);
            if (str5 == null) {
                str5 = "";
            }
            String detectedPlayerIframeUrl12 = browserTab.getDetectedPlayerIframeUrl();
            if (!StringsKt.isBlank(str5)) {
                Result.Companion companion1116 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment1111 = this;
                Uri uri13 = Uri.parse(str5);
                scheme = uri13.getScheme();
                if (scheme != null) {
                    str9 = null;
                } else {
                    str9 = null;
                }
                objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = null;
                }
                str7 = (String) objM11376constructorimpl2;
                if (str7 != null) {
                    mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                    str8 = mutableMap.get(HttpHeaders.ORIGIN);
                    if (str8 != null) {
                        mutableMap.put(HttpHeaders.ORIGIN, str7);
                    } else {
                        mutableMap.put(HttpHeaders.ORIGIN, str7);
                    }
                }
            }
        } else {
            mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(strSanitizeAndNormalizeMediaUrl, browserTab.getUrl(), browserTab.getDetectedPlayerIframeUrl(), mutableMap));
            str5 = mutableMap.get(HttpHeaders.REFERER);
            if (str5 == null) {
                str5 = "";
            }
            String detectedPlayerIframeUrl13 = browserTab.getDetectedPlayerIframeUrl();
            if (!StringsKt.isBlank(str5)) {
                Result.Companion companion1117 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment1112 = this;
                Uri uri14 = Uri.parse(str5);
                scheme = uri14.getScheme();
                if (scheme != null) {
                    str9 = null;
                } else {
                    str9 = null;
                }
                objM11376constructorimpl2 = Result.m11376constructorimpl(str9);
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = null;
                }
                str7 = (String) objM11376constructorimpl2;
                if (str7 != null) {
                    mutableMap.put(HttpHeaders.REFERER, str7 + "/");
                    str8 = mutableMap.get(HttpHeaders.ORIGIN);
                    if (str8 != null) {
                        mutableMap.put(HttpHeaders.ORIGIN, str7);
                    } else {
                        mutableMap.put(HttpHeaders.ORIGIN, str7);
                    }
                }
            }
        }
        map = mutableMap;
        it = browserTab.getSniffedVideos().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals(((SniffedMedia) next).getUrl(), strSanitizeAndNormalizeMediaUrl, true));
        sniffedMedia = (SniffedMedia) next;
        if (sniffedMedia != null) {
            if (durationSec > 0) {
                sniffedMedia.setDurationSec(durationSec);
            }
            if (!StringsKt.isBlank(resolution)) {
                sniffedMedia.setResolution(resolution);
            }
            if (z) {
                sniffedMedia.setHeaders(map);
                sniffedMedia.setSource(source);
                z5 = true;
                sniffedMedia.setValidated(true);
            } else {
                z5 = true;
            }
            if (sniffedMedia.isLikelyMainContent()) {
                z6 = z5;
            } else {
                z6 = z5;
            }
            sniffedMedia.setLikelyMainContent(z6);
            sniffedMedia.setAdOrPreview(z2);
            if (Intrinsics.areEqual(browserTab, getCurrentTab())) {
                updatePlayButtonState();
                return;
            }
            return;
        }
        browserTab2 = browserTab;
        str10 = str;
        str11 = str2;
        map2 = map;
        sniffedMedia2 = new SniffedMedia(strSanitizeAndNormalizeMediaUrl, map2, source, durationSec, resolution, str3, str11, z4, z2, z, 0L, 1024, null);
        Log.d(this.TAG, "🎯 [GeckoBrowser] Video akışı yakalandı (" + source + " - " + str3 + " - " + str11 + " - Ad:" + z2 + " - Main:" + z4 + "): " + StringsKt.take(strSanitizeAndNormalizeMediaUrl, 150));
        browserTab2.getSniffedVideos().add(sniffedMedia2);
        if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
            updatePlayButtonState();
        }
        List<String> gateParamKeys7 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys();
        Result.Companion companion1118 = Result.INSTANCE;
        WebBrowserFragment webBrowserFragment1113 = this;
        objM11376constructorimpl3 = Result.m11376constructorimpl(Uri.parse(strSanitizeAndNormalizeMediaUrl));
        obj = objM11376constructorimpl3;
        if (Result.m11382isFailureimpl(obj)) {
            obj = null;
        }
        uri = (Uri) obj;
        it2 = gateParamKeys7.iterator();
        while (true) {
            if (!it2.hasNext()) {
                pair = null;
                break;
            }
            str17 = (String) it2.next();
            if (uri != null) {
                queryParameter = uri.getQueryParameter(str17);
            } else {
                queryParameter = null;
            }
            str18 = queryParameter;
            if (str18 != null) {
                pair2 = null;
            } else {
                pair2 = null;
            }
            if (pair2 != null) {
                pair = pair2;
                break;
            }
        }
        if (pair != null) {
            gateTokenByHost.put(str11, pair);
            strComponent1 = pair.component1();
            strComponent2 = pair.component2();
            size = browserTab2.getSniffedSubtitles().size();
            i = 0;
            while (i < size) {
                extractedSubtitle = browserTab2.getSniffedSubtitles().get(i);
                Result.Companion companion1119 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment1114 = this;
                host2 = Uri.parse(extractedSubtitle.getUrl()).getHost();
                if (host2 == null) {
                    host2 = "";
                }
                String lowerCase8 = host2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase8, str10);
                objM11376constructorimpl5 = Result.m11376constructorimpl(lowerCase8);
                if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                    objM11376constructorimpl5 = "";
                }
                if (Intrinsics.areEqual((String) objM11376constructorimpl5, str11)) {
                    str14 = str10;
                    str15 = strSanitizeAndNormalizeMediaUrl;
                    map4 = map2;
                    if (!StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                        if (StringsKt.contains$default((CharSequence) extractedSubtitle.getUrl(), (CharSequence) "?", false, 2, (Object) null)) {
                            str16 = "&";
                        } else {
                            str16 = "?";
                        }
                        String str29 = extractedSubtitle.getUrl() + str16 + strComponent1 + "=" + strComponent2;
                        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles7 = browserTab2.getSniffedSubtitles();
                        Intrinsics.checkNotNull(extractedSubtitle);
                        sniffedSubtitles7.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, str29, null, null, 6, null));
                        Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı URL'sine akış kapı parametresi (" + strComponent1 + ") eklendi: " + str29);
                    }
                } else {
                    str14 = str10;
                    str15 = strSanitizeAndNormalizeMediaUrl;
                    map4 = map2;
                }
                i++;
                map2 = map4;
                strSanitizeAndNormalizeMediaUrl = str15;
                str10 = str14;
            }
        }
        str12 = strSanitizeAndNormalizeMediaUrl;
        map3 = map2;
        if (isPassiveUnverifiedGuess(sniffedMedia2)) {
            str13 = str4;
            obj2 = null;
            if (!StringsKt.contains$default((CharSequence) str13, (CharSequence) "master.txt", false, 2, (Object) null)) {
                sniffedMedia2.setValidated(true);
                sniffedMedia2.setLikelyMainContent(true);
                if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                    updatePlayButtonState();
                    return;
                }
                return;
            }
            sniffedMedia2.setValidated(true);
            sniffedMedia2.setLikelyMainContent(true);
            if (Intrinsics.areEqual(browserTab2, getCurrentTab())) {
                updatePlayButtonState();
                return;
            }
            return;
        }
        obj2 = null;
        if (z) {
            long pageSessionId7 = browserTab2.getPageSessionId();
            Result.Companion companion11110 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment1115 = this;
            LifecycleOwner viewLifecycleOwner7 = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner7, "getViewLifecycleOwner(...)");
            objM11376constructorimpl4 = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner7));
            obj3 = objM11376constructorimpl4;
            if (Result.m11382isFailureimpl(obj3)) {
                obj3 = obj2;
            }
            lifecycleScope = (LifecycleCoroutineScope) obj3;
            if (lifecycleScope == null) {
                lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
            }
            BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass3(str12, map3, this, browserTab2, pageSessionId7, sniffedMedia2, null), 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean addSniffedMedia$lambda$1(String str, SniffedMedia sniffedMedia) {
        return UnifiedNetworkInterceptor.INSTANCE.isMoreCompleteVersionOf(str, sniffedMedia.getUrl());
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$addSniffedMedia$3, reason: invalid class name */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$addSniffedMedia$3", f = "WebBrowserFragment.kt", i = {1}, l = {3946, 3947}, m = "invokeSuspend", n = {"validation"}, s = {"L$0"}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $capturedSessionId;
        final /* synthetic */ String $cleanUrl;
        final /* synthetic */ Map<String, String> $effectiveHeaders;
        final /* synthetic */ SniffedMedia $media;
        final /* synthetic */ BrowserTab $tab;
        Object L$0;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(String str, Map<String, String> map, WebBrowserFragment webBrowserFragment, BrowserTab browserTab, long j, SniffedMedia sniffedMedia, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$cleanUrl = str;
            this.$effectiveHeaders = map;
            this.this$0 = webBrowserFragment;
            this.$tab = browserTab;
            this.$capturedSessionId = j;
            this.$media = sniffedMedia;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$cleanUrl, this.$effectiveHeaders, this.this$0, this.$tab, this.$capturedSessionId, this.$media, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x0061, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WebBrowserFragment.AnonymousClass3.AnonymousClass1(r12.this$0, r12.$tab, r12.$capturedSessionId, r12.$media, r9, r12.$cleanUrl, null), r12) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r13) {
            /*
                r12 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r12.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L22
                if (r1 == r3) goto L1e
                if (r1 != r2) goto L16
                java.lang.Object r0 = r12.L$0
                com.gunes.tv.StreamProbeValidator$ValidationResult r0 = (com.gunes.tv.StreamProbeValidator.ValidationResult) r0
                kotlin.ResultKt.throwOnFailure(r13)
                goto L64
            L16:
                java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r13.<init>(r0)
                throw r13
            L1e:
                kotlin.ResultKt.throwOnFailure(r13)
                goto L37
            L22:
                kotlin.ResultKt.throwOnFailure(r13)
                com.gunes.tv.StreamProbeValidator r13 = com.gunes.tv.StreamProbeValidator.INSTANCE
                java.lang.String r1 = r12.$cleanUrl
                java.util.Map<java.lang.String, java.lang.String> r4 = r12.$effectiveHeaders
                r5 = r12
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r12.label = r3
                java.lang.Object r13 = r13.probeStream(r1, r4, r5)
                if (r13 != r0) goto L37
                goto L63
            L37:
                r9 = r13
                com.gunes.tv.StreamProbeValidator$ValidationResult r9 = (com.gunes.tv.StreamProbeValidator.ValidationResult) r9
                kotlinx.coroutines.MainCoroutineDispatcher r13 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r13 = (kotlin.coroutines.CoroutineContext) r13
                com.gunes.tv.WebBrowserFragment$addSniffedMedia$3$1 r3 = new com.gunes.tv.WebBrowserFragment$addSniffedMedia$3$1
                com.gunes.tv.WebBrowserFragment r4 = r12.this$0
                com.gunes.tv.WebBrowserFragment$BrowserTab r5 = r12.$tab
                long r6 = r12.$capturedSessionId
                com.gunes.tv.WebBrowserFragment$SniffedMedia r8 = r12.$media
                java.lang.String r10 = r12.$cleanUrl
                r11 = 0
                r3.<init>(r4, r5, r6, r8, r9, r10, r11)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r1 = r12
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                java.lang.Object r4 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r9)
                r12.L$0 = r4
                r12.label = r2
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r13, r3, r1)
                if (r13 != r0) goto L64
            L63:
                return r0
            L64:
                kotlin.Unit r13 = kotlin.Unit.INSTANCE
                return r13
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment.AnonymousClass3.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$addSniffedMedia$3$1, reason: invalid class name */
        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$addSniffedMedia$3$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ long $capturedSessionId;
            final /* synthetic */ String $cleanUrl;
            final /* synthetic */ SniffedMedia $media;
            final /* synthetic */ BrowserTab $tab;
            final /* synthetic */ StreamProbeValidator.ValidationResult $validation;
            int label;
            final /* synthetic */ WebBrowserFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, long j, SniffedMedia sniffedMedia, StreamProbeValidator.ValidationResult validationResult, String str, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = webBrowserFragment;
                this.$tab = browserTab;
                this.$capturedSessionId = j;
                this.$media = sniffedMedia;
                this.$validation = validationResult;
                this.$cleanUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, this.$tab, this.$capturedSessionId, this.$media, this.$validation, this.$cleanUrl, continuation);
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
                if (!this.this$0.isAdded() || this.$tab.getPageSessionId() != this.$capturedSessionId || !this.$tab.getSniffedVideos().contains(this.$media)) {
                    return Unit.INSTANCE;
                }
                StreamProbeValidator.ValidationResult validationResult = this.$validation;
                if (validationResult instanceof StreamProbeValidator.ValidationResult.ValidVod) {
                    this.$media.setValidated(true);
                    this.$media.setLikelyMainContent(true);
                    this.$media.setAdOrPreview(false);
                    if (this.$media.getDurationSec() <= 0 && ((StreamProbeValidator.ValidationResult.ValidVod) this.$validation).getDurationSec() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                        this.$media.setDurationSec((int) ((StreamProbeValidator.ValidationResult.ValidVod) this.$validation).getDurationSec());
                    }
                    if (Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab())) {
                        this.this$0.updatePlayButtonState();
                    }
                } else if (validationResult instanceof StreamProbeValidator.ValidationResult.ValidLive) {
                    this.$media.setValidated(true);
                    this.$media.setLikelyMainContent(true);
                    this.$media.setAdOrPreview(false);
                    if (Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab())) {
                        this.this$0.updatePlayButtonState();
                    }
                } else if (validationResult instanceof StreamProbeValidator.ValidationResult.Invalid) {
                    Log.w(this.this$0.TAG, "🚫 [GeckoBrowser Probe Reddedildi] " + ((StreamProbeValidator.ValidationResult.Invalid) this.$validation).getReason() + ": " + StringsKt.take(this.$cleanUrl, 120));
                    this.$tab.getSniffedVideos().remove(this.$media);
                    if (Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab())) {
                        this.this$0.updatePlayButtonState();
                    }
                } else if (!(validationResult instanceof StreamProbeValidator.ValidationResult.Indeterminate)) {
                    throw new NoWhenBranchMatchedException();
                }
                return Unit.INSTANCE;
            }
        }
    }

    static /* synthetic */ void addSniffedSubtitleRaw$default(WebBrowserFragment webBrowserFragment, String str, String str2, String str3, BrowserTab browserTab, int i, Object obj) {
        if ((i & 8) != 0) {
            browserTab = null;
        }
        webBrowserFragment.addSniffedSubtitleRaw(str, str2, str3, browserTab);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v47, types: [T, java.lang.String] */
    private final void addSniffedSubtitleRaw(String rawUrl, String rawLabel, String rawLang, BrowserTab targetTab) {
        BrowserTab browserTab;
        Object objM11376constructorimpl;
        Pair<String, String> pair;
        if (targetTab == null) {
            BrowserTab currentTab = getCurrentTab();
            if (currentTab == null) {
                return;
            } else {
                browserTab = currentTab;
            }
        } else {
            browserTab = targetTab;
        }
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = StringsKt.trim((CharSequence) rawUrl).toString();
        if (StringsKt.isBlank((CharSequence) objectRef.element) || !StringsKt.startsWith((String) objectRef.element, ProxyConfig.MATCH_HTTP, true)) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse((String) objectRef.element));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Uri uri = (Uri) objM11376constructorimpl;
        String host = uri != null ? uri.getHost() : null;
        if (host == null) {
            host = "";
        }
        String lowerCase = host.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        int i = 0;
        if (!StringsKt.isBlank(lowerCase)) {
            Iterator<T> it = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys().iterator();
            do {
                if (!it.hasNext()) {
                    pair = null;
                    break;
                }
                String str = (String) it.next();
                String queryParameter = uri != null ? uri.getQueryParameter(str) : null;
                String str2 = queryParameter;
                pair = (str2 == null || StringsKt.isBlank(str2)) ? null : new Pair<>(str, queryParameter);
            } while (pair == null);
            if (pair != null) {
                gateTokenByHost.put(lowerCase, pair);
            } else {
                Pair<String, String> pair2 = gateTokenByHost.get(lowerCase);
                if (pair2 != null) {
                    String strComponent1 = pair2.component1();
                    String strComponent2 = pair2.component2();
                    if (!StringsKt.contains$default((CharSequence) objectRef.element, (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                        String str3 = StringsKt.contains$default((CharSequence) objectRef.element, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?";
                        objectRef.element = objectRef.element + str3 + strComponent1 + "=" + strComponent2;
                    }
                }
            }
        }
        UnifiedNetworkInterceptor unifiedNetworkInterceptor = UnifiedNetworkInterceptor.INSTANCE;
        String str4 = (String) objectRef.element;
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles = browserTab.getSniffedSubtitles();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(sniffedSubtitles, 10));
        Iterator<T> it2 = sniffedSubtitles.iterator();
        while (it2.hasNext()) {
            arrayList.add(((IframeVideoExtractor.ExtractedSubtitle) it2.next()).getUrl());
        }
        if (unifiedNetworkInterceptor.isTruncatedPrefixOfExisting(str4, arrayList)) {
            return;
        }
        CollectionsKt.removeAll((List) browserTab.getSniffedSubtitles(), new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(WebBrowserFragment.addSniffedSubtitleRaw$lambda$3(objectRef, (IframeVideoExtractor.ExtractedSubtitle) obj));
            }
        });
        Iterator<IframeVideoExtractor.ExtractedSubtitle> it3 = browserTab.getSniffedSubtitles().iterator();
        while (true) {
            if (!it3.hasNext()) {
                i = -1;
                break;
            } else if (StringsKt.equals(it3.next().getUrl(), (String) objectRef.element, true)) {
                break;
            } else {
                i++;
            }
        }
        if (i >= 0) {
            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = browserTab.getSniffedSubtitles().get(i);
            if (IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle.getLabel()) || Intrinsics.areEqual(extractedSubtitle.getLabel(), "Bilinmeyen")) {
                String str5 = rawLabel;
                if (StringsKt.isBlank(str5) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(rawLabel)) {
                    return;
                }
                Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage((String) objectRef.element, rawLabel, rawLang);
                String strComponent3 = pairGuessSubtitleLanguage.component1();
                String strComponent4 = pairGuessSubtitleLanguage.component2();
                if (!StringsKt.isBlank(str5) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(rawLabel)) {
                    strComponent4 = IframeVideoExtractorNavigationKt.unescapeUnicode(rawLabel);
                }
                String str6 = strComponent4;
                CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles2 = browserTab.getSniffedSubtitles();
                Intrinsics.checkNotNull(extractedSubtitle);
                sniffedSubtitles2.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, null, str6, strComponent3, 1, null));
                Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı etiketi güncellendi: " + str6 + " (" + strComponent3 + ") -> " + StringsKt.take((String) objectRef.element, 120));
                return;
            }
            return;
        }
        Pair<String, String> pairGuessSubtitleLanguage2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage((String) objectRef.element, rawLabel, rawLang);
        String strComponent5 = pairGuessSubtitleLanguage2.component1();
        String strComponent6 = pairGuessSubtitleLanguage2.component2();
        if (!StringsKt.isBlank(rawLabel) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(rawLabel)) {
            strComponent6 = IframeVideoExtractorNavigationKt.unescapeUnicode(rawLabel);
        }
        addSniffedSubtitle((String) objectRef.element, strComponent6, strComponent5, browserTab);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final boolean addSniffedSubtitleRaw$lambda$3(Ref.ObjectRef objectRef, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle) {
        return UnifiedNetworkInterceptor.INSTANCE.isMoreCompleteVersionOf((String) objectRef.element, extractedSubtitle.getUrl());
    }

    static /* synthetic */ void addSniffedSubtitle$default(WebBrowserFragment webBrowserFragment, String str, String str2, String str3, BrowserTab browserTab, int i, Object obj) {
        if ((i & 8) != 0) {
            browserTab = null;
        }
        webBrowserFragment.addSniffedSubtitle(str, str2, str3, browserTab);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v3, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r12v48, types: [T, java.lang.String] */
    public final void addSniffedSubtitle(String url, String label, String lang, BrowserTab targetTab) {
        Object objM11376constructorimpl;
        int i;
        Object objM11376constructorimpl2;
        FragmentActivity activity;
        Object objM11376constructorimpl3;
        Pair<String, String> pair;
        if (targetTab == null && (targetTab = getCurrentTab()) == null) {
            return;
        }
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = StringsKt.trim((CharSequence) url).toString();
        if (StringsKt.isBlank((CharSequence) objectRef.element)) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse((String) objectRef.element));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Uri uri = (Uri) objM11376constructorimpl;
        String host = uri != null ? uri.getHost() : null;
        if (host == null) {
            host = "";
        }
        String lowerCase = host.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        int i2 = 0;
        if (!StringsKt.isBlank(lowerCase)) {
            Iterator<T> it = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys().iterator();
            do {
                if (!it.hasNext()) {
                    pair = null;
                    break;
                }
                String str = (String) it.next();
                String queryParameter = uri != null ? uri.getQueryParameter(str) : null;
                String str2 = queryParameter;
                pair = (str2 == null || StringsKt.isBlank(str2)) ? null : new Pair<>(str, queryParameter);
            } while (pair == null);
            if (pair != null) {
                gateTokenByHost.put(lowerCase, pair);
            } else {
                Pair<String, String> pair2 = gateTokenByHost.get(lowerCase);
                if (pair2 != null) {
                    String strComponent1 = pair2.component1();
                    String strComponent2 = pair2.component2();
                    if (!StringsKt.contains$default((CharSequence) objectRef.element, (CharSequence) (strComponent1 + "="), false, 2, (Object) null)) {
                        String str3 = StringsKt.contains$default((CharSequence) objectRef.element, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?";
                        objectRef.element = objectRef.element + str3 + strComponent1 + "=" + strComponent2;
                    }
                }
            }
        }
        UnifiedNetworkInterceptor unifiedNetworkInterceptor = UnifiedNetworkInterceptor.INSTANCE;
        String str4 = (String) objectRef.element;
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles = targetTab.getSniffedSubtitles();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(sniffedSubtitles, 10));
        Iterator<T> it2 = sniffedSubtitles.iterator();
        while (it2.hasNext()) {
            arrayList.add(((IframeVideoExtractor.ExtractedSubtitle) it2.next()).getUrl());
        }
        if (unifiedNetworkInterceptor.isTruncatedPrefixOfExisting(str4, arrayList)) {
            return;
        }
        CollectionsKt.removeAll((List) targetTab.getSniffedSubtitles(), new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda48
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(WebBrowserFragment.addSniffedSubtitle$lambda$3(objectRef, (IframeVideoExtractor.ExtractedSubtitle) obj));
            }
        });
        Iterator<IframeVideoExtractor.ExtractedSubtitle> it3 = targetTab.getSniffedSubtitles().iterator();
        int i3 = 0;
        while (true) {
            i = -1;
            if (!it3.hasNext()) {
                i3 = -1;
                break;
            } else if (StringsKt.equals(it3.next().getUrl(), (String) objectRef.element, true)) {
                break;
            } else {
                i3++;
            }
        }
        if (i3 >= 0) {
            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = targetTab.getSniffedSubtitles().get(i3);
            if ((!IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle.getLabel()) && !Intrinsics.areEqual(extractedSubtitle.getLabel(), "Bilinmeyen")) || StringsKt.isBlank(label) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(label) || Intrinsics.areEqual(label, "Bilinmeyen")) {
                return;
            }
            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles2 = targetTab.getSniffedSubtitles();
            Intrinsics.checkNotNull(extractedSubtitle);
            sniffedSubtitles2.set(i3, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, null, label, lang, 1, null));
            return;
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment2 = this;
            String host2 = Uri.parse((String) objectRef.element).getHost();
            if (host2 == null) {
                host2 = "";
            }
            String lowerCase2 = host2.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            objM11376constructorimpl2 = Result.m11376constructorimpl(lowerCase2);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
            objM11376constructorimpl2 = "";
        }
        String str5 = (String) objM11376constructorimpl2;
        if (!StringsKt.isBlank(str5) && !StringsKt.isBlank(label) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(label)) {
            for (IframeVideoExtractor.ExtractedSubtitle extractedSubtitle2 : targetTab.getSniffedSubtitles()) {
                try {
                    Result.Companion companion5 = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment3 = this;
                    String host3 = Uri.parse(extractedSubtitle2.getUrl()).getHost();
                    if (host3 == null) {
                        host3 = "";
                    }
                    String lowerCase3 = host3.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    objM11376constructorimpl3 = Result.m11376constructorimpl(lowerCase3);
                } catch (Throwable th3) {
                    Result.Companion companion6 = Result.INSTANCE;
                    objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
                    objM11376constructorimpl3 = "";
                }
                if (Intrinsics.areEqual((String) objM11376constructorimpl3, str5) && StringsKt.equals(extractedSubtitle2.getLanguage(), lang, true) && StringsKt.equals(extractedSubtitle2.getLabel(), label, true)) {
                    i = i2;
                    break;
                }
                i2++;
            }
        }
        final IframeVideoExtractor.ExtractedSubtitle extractedSubtitle3 = new IframeVideoExtractor.ExtractedSubtitle((String) objectRef.element, label, lang);
        if (i >= 0) {
            Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı tokenı güncellendi: " + label + " (" + lang + ") -> " + StringsKt.take((String) objectRef.element, 120));
            targetTab.getSniffedSubtitles().set(i, extractedSubtitle3);
            if (!this.isAutoDispatchMode || (activity = getActivity()) == null) {
                return;
            }
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda49
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.addSniffedSubtitle$lambda$7(this.f$0, extractedSubtitle3);
                }
            });
            return;
        }
        Log.d(this.TAG, "💬 [GeckoBrowser] Altyazı yakalandı: " + label + " (" + lang + ") -> " + StringsKt.take((String) objectRef.element, 120));
        targetTab.getSniffedSubtitles().add(extractedSubtitle3);
        if (this.isAutoDispatchMode) {
            Job job = this.autoDispatchJob;
            if (job != null && job.isActive()) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                FragmentActivity activity2 = getActivity();
                if (activity2 != null) {
                    activity2.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda50
                        @Override // java.lang.Runnable
                        public final void run() {
                            WebBrowserFragment.addSniffedSubtitle$lambda$8$0(this.f$0);
                        }
                    });
                }
            }
            FragmentActivity activity3 = getActivity();
            if (activity3 != null) {
                activity3.runOnUiThread(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda51
                    @Override // java.lang.Runnable
                    public final void run() {
                        WebBrowserFragment.addSniffedSubtitle$lambda$9(this.f$0, extractedSubtitle3);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final boolean addSniffedSubtitle$lambda$3(Ref.ObjectRef objectRef, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle) {
        return UnifiedNetworkInterceptor.INSTANCE.isMoreCompleteVersionOf((String) objectRef.element, extractedSubtitle.getUrl());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addSniffedSubtitle$lambda$7(WebBrowserFragment webBrowserFragment, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle) {
        Function1<? super IframeVideoExtractor.ExtractedSubtitle, Unit> function1 = webBrowserFragment.onAutoDispatchSubtitleFound;
        if (function1 != null) {
            function1.invoke(extractedSubtitle);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addSniffedSubtitle$lambda$8$0(WebBrowserFragment webBrowserFragment) {
        if (webBrowserFragment.isAdded()) {
            webBrowserFragment.handlePlayInPlayerClick();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addSniffedSubtitle$lambda$9(WebBrowserFragment webBrowserFragment, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle) {
        Function1<? super IframeVideoExtractor.ExtractedSubtitle, Unit> function1 = webBrowserFragment.onAutoDispatchSubtitleFound;
        if (function1 != null) {
            function1.invoke(extractedSubtitle);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isValidPlayerIframeCandidate(String iframeUrl, String pageUrl) {
        Object objM11376constructorimpl;
        if (!StringsKt.startsWith(iframeUrl, "http://", true) && !StringsKt.startsWith(iframeUrl, "https://", true)) {
            return false;
        }
        String lowerCase = iframeUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "adtrafficquality.google", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/sodar/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "googlesyndication", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "doubleclick", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "facebook.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "google.com/recaptcha", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "cloudflare.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "challenge-platform", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "yandex", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "gemius.pl", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "scorecardresearch", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "taboola.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "outbrain.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/m.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed/sheila", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/sheila/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "about:blank", false, 2, (Object) null)) {
            String lowerCase2 = pageUrl.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            if (!Intrinsics.areEqual(lowerCase, lowerCase2)) {
                String lowerCase3 = pageUrl.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube.com/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube-nocookie.com/embed", false, 2, (Object) null)) {
                    String str2 = lowerCase3;
                    if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "youtube.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "youtu.be", false, 2, (Object) null)) {
                        return false;
                    }
                }
                try {
                    Result.Companion companion = Result.INSTANCE;
                    WebBrowserFragment webBrowserFragment = this;
                    objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(iframeUrl));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                Uri uri = (Uri) objM11376constructorimpl;
                if (uri != null) {
                    String path = uri.getPath();
                    if (path == null) {
                        path = "";
                    }
                    String lowerCase4 = path.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                    if (!StringsKt.endsWith$default(lowerCase4, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".gif", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".webp", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".ico", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".js", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase4, ".css", false, 2, (Object) null)) {
                        String query = uri.getQuery();
                        String str3 = query != null ? query : "";
                        if ((lowerCase4.length() != 0 && !Intrinsics.areEqual(lowerCase4, "/")) || str3.length() != 0) {
                        }
                    }
                    return false;
                }
                return true;
            }
        }
        return false;
    }

    private final int scoreBrowserIframeCandidate(String iframeUrl, String pageUrl) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String lowerCase = iframeUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            String host = Uri.parse(pageUrl).getHost();
            if (host == null) {
                host = "";
            }
            String lowerCase2 = host.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(lowerCase2);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        String str = (String) objM11376constructorimpl;
        try {
            Result.Companion companion3 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment2 = this;
            String host2 = Uri.parse(iframeUrl).getHost();
            if (host2 == null) {
                host2 = "";
            }
            String lowerCase3 = host2.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
            objM11376constructorimpl2 = Result.m11376constructorimpl(lowerCase3);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        String str2 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl2) ? "" : objM11376constructorimpl2);
        int i = (StringsKt.isBlank(str2) || StringsKt.isBlank(str) || Intrinsics.areEqual(str2, str)) ? 10 : 50;
        String str3 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/vod/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "molystream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "rapidvid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "closeload", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "pilavyer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "dplayer", false, 2, (Object) null)) {
            i += 50;
        }
        return StringsKt.contains$default((CharSequence) str3, (CharSequence) "/player/", false, 2, (Object) null) ? i + 20 : i;
    }

    private final String extractYouTubeVideoId(String url) {
        return YouTubeHelper.INSTANCE.extractVideoId(url);
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void openYouTubePlayer$default(WebBrowserFragment webBrowserFragment, String str, String str2, String str3, List list, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = null;
        }
        if ((i & 8) != 0) {
            list = null;
        }
        webBrowserFragment.openYouTubePlayer(str, str2, str3, list);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0032  */
    /* JADX WARN: Code duplicated, block: B:21:0x0035  */
    /* JADX WARN: Code duplicated, block: B:22:0x0037 A[PHI: r10
      0x0037: PHI (r10v11 'title' java.lang.String) = (r10v4 'title' java.lang.String), (r10v13 'title' java.lang.String) binds: [B:20:0x0033, B:8:0x0011] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:9:0x0013 A[Catch: Exception -> 0x0082, TRY_LEAVE, TryCatch #0 {Exception -> 0x0082, blocks: (B:2:0x0000, B:4:0x0006, B:23:0x0038, B:25:0x0040, B:28:0x0047, B:30:0x004f, B:32:0x0056, B:33:0x005e, B:9:0x0013, B:12:0x001b, B:14:0x0021, B:16:0x002a), top: B:38:0x0000 }] */
    private final void openYouTubePlayer(String videoId, String title, String channelName, List<YouTubeQueueItem> queue) {
        BrowserTab currentTab;
        String str;
        try {
            stopAndPauseAllWebPlayback();
            if (title != null) {
                if (StringsKt.isBlank(title)) {
                    title = null;
                }
                if (title == null) {
                    currentTab = getCurrentTab();
                    if (currentTab != null) {
                        title = null;
                    } else {
                        title = null;
                    }
                    if (title == null) {
                        str = "YouTube";
                    } else {
                        str = title;
                    }
                } else {
                    str = title;
                }
            } else {
                currentTab = getCurrentTab();
                if (currentTab != null || (title = currentTab.getTitle()) == null || StringsKt.isBlank(title) || StringsKt.equals(title, "YouTube", true)) {
                    title = null;
                }
                if (title == null) {
                    str = "YouTube";
                } else {
                    str = title;
                }
            }
            FragmentActivity activity = getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                mainActivity.openYouTubeVideo(videoId, str, channelName, queue, false);
            } else {
                getParentFragmentManager().beginTransaction().add(R.id.main_content, YouTubePlayerFragment.INSTANCE.newInstance(videoId, str, channelName, queue != null ? new ArrayList<>(queue) : null, false), YouTubePlayerFragment.FRAGMENT_TAG).addToBackStack("web_youtube_player").commitAllowingStateLoss();
            }
        } catch (Exception e) {
            Log.e(this.TAG, "YouTubePlayerFragment başlatılamadı: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updatePlayButtonState() {
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles;
        BrowserTab currentTab = getCurrentTab();
        View view = null;
        String url = currentTab != null ? currentTab.getUrl() : null;
        if (url == null) {
            url = "";
        }
        boolean z = extractYouTubeVideoId(url) != null;
        CopyOnWriteArrayList<SniffedMedia> sniffedVideoUrls = getSniffedVideoUrls();
        ArrayList arrayList = new ArrayList();
        for (Object obj : sniffedVideoUrls) {
            if (!((SniffedMedia) obj).isAdOrPreview()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        int size = arrayList2.size();
        boolean z2 = (z && size == 0) ? false : true;
        View view2 = this.dividerFabDownload;
        if (view2 != null && this.btnDownloadInFab != null) {
            int i = z2 ? 0 : 8;
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("dividerFabDownload");
                view2 = null;
            }
            view2.setVisibility(i);
            ImageView imageView = this.btnDownloadInFab;
            if (imageView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnDownloadInFab");
                imageView = null;
            }
            imageView.setVisibility(i);
        }
        if (z || size > 0) {
            TextView textView = this.tvPlayButtonText;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPlayButtonText");
                textView = null;
            }
            textView.setText(getString((z && size == 0) ? R.string.ui_browser_play_on_youtube : R.string.ui_browser_video_ready));
            TextView textView2 = this.tvDetectedBadge;
            if (textView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvDetectedBadge");
                textView2 = null;
            }
            textView2.setText((z && size == 0) ? "1" : String.valueOf(size));
            TextView textView3 = this.tvDetectedBadge;
            if (textView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvDetectedBadge");
                textView3 = null;
            }
            textView3.setVisibility(0);
            View view3 = this.btnPlayInPlayer;
            if (view3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
                view3 = null;
            }
            view3.animate().scaleX(1.05f).scaleY(1.05f).setDuration(200L).start();
            if (!this.isAutoDispatchMode || this.isAutoplayDispatched.get()) {
                return;
            }
            if (!z) {
                ArrayList<SniffedMedia> arrayList3 = arrayList2;
                if ((arrayList3 instanceof Collection) && arrayList3.isEmpty()) {
                    return;
                }
                for (SniffedMedia sniffedMedia : arrayList3) {
                    if (!TurkuvazResolver.INSTANCE.isUnsignedAtvDaionManifestUrl(sniffedMedia.getUrl())) {
                        Intrinsics.checkNotNull(sniffedMedia);
                        if (isPassiveUnverifiedGuess(sniffedMedia)) {
                            continue;
                        } else if (!sniffedMedia.isValidated() && !UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(sniffedMedia.getSource()) && sniffedMedia.getDurationSec() < 300 && !isHlsUrl(sniffedMedia.getUrl())) {
                            String lowerCase = sniffedMedia.getUrl().toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            String str = lowerCase;
                            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/nl.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/nm.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null)) {
                            }
                        }
                    }
                }
                return;
            }
            if (this.isAutoplayDispatched.compareAndSet(false, true)) {
                BrowserTab currentTab2 = getCurrentTab();
                long j = (currentTab2 == null || (sniffedSubtitles = currentTab2.getSniffedSubtitles()) == null || !(sniffedSubtitles.isEmpty() ^ true)) ? 400L : 0L;
                Log.i(this.TAG, "🚀 [Tek Yapı - Otomatik Devir] Video hazır! 'Player'da Oynat' butonu otomatik tetikleniyor... (Altyazı payı: " + j + "ms)");
                Job job = this.autoDispatchJob;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                this.autoDispatchJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new C07481(j, this, null), 2, null);
                return;
            }
            return;
        }
        TextView textView4 = this.tvPlayButtonText;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvPlayButtonText");
            textView4 = null;
        }
        textView4.setText(getString(R.string.ui_browser_play_in_player));
        TextView textView5 = this.tvDetectedBadge;
        if (textView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvDetectedBadge");
            textView5 = null;
        }
        textView5.setVisibility(8);
        View view4 = this.btnPlayInPlayer;
        if (view4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayInPlayer");
        } else {
            view = view4;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(200L).start();
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$updatePlayButtonState$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$updatePlayButtonState$1", f = "WebBrowserFragment.kt", i = {}, l = {4272}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07481 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $delayMs;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07481(long j, WebBrowserFragment webBrowserFragment, Continuation<? super C07481> continuation) {
            super(2, continuation);
            this.$delayMs = j;
            this.this$0 = webBrowserFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07481(this.$delayMs, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07481) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                long j = this.$delayMs;
                if (j > 0) {
                    this.label = 1;
                    if (DelayKt.delay(j, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            if (this.this$0.isAdded()) {
                this.this$0.handlePlayInPlayerClick();
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:119:0x0232  */
    /* JADX WARN: Code duplicated, block: B:122:0x0250  */
    /* JADX WARN: Code duplicated, block: B:124:0x0255  */
    /* JADX WARN: Code duplicated, block: B:131:0x0268  */
    /* JADX WARN: Code duplicated, block: B:134:0x0271  */
    /* JADX WARN: Code duplicated, block: B:136:0x0275  */
    /* JADX WARN: Code duplicated, block: B:138:0x027d  */
    /* JADX WARN: Code duplicated, block: B:139:0x027f  */
    /* JADX WARN: Code duplicated, block: B:142:0x0288  */
    /* JADX WARN: Code duplicated, block: B:161:0x02f8  */
    /* JADX WARN: Code duplicated, block: B:164:0x0303  */
    /* JADX WARN: Code duplicated, block: B:166:? A[RETURN, SYNTHETIC] */
    private final long scoreMediaCandidate(SniffedMedia media) {
        String formatType;
        int iHashCode;
        long j;
        String str;
        long j2;
        long j3;
        long j4;
        long jCoerceAtMost = !media.isAdOrPreview() ? 1000000L : 0L;
        if (media.isValidated()) {
            jCoerceAtMost += 4000000;
        }
        if (UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(media.getSource())) {
            jCoerceAtMost += DashMediaSource.MIN_LIVE_DEFAULT_START_POSITION_US;
        }
        if (UnifiedNetworkInterceptor.INSTANCE.hasAuthToken(media.getUrl())) {
            jCoerceAtMost += 2500000;
        }
        if (TurkuvazResolver.INSTANCE.isUnsignedAtvDaionManifestUrl(media.getUrl())) {
            jCoerceAtMost -= DashMediaSource.MIN_LIVE_DEFAULT_START_POSITION_US;
        } else if (TurkuvazResolver.INSTANCE.isSignedStreamUrl(media.getUrl())) {
            jCoerceAtMost += 6000000;
        }
        if (StringsKt.startsWith$default(media.getSource(), "passive_script", false, 2, (Object) null) || StringsKt.startsWith$default(media.getSource(), "unpacked_script", false, 2, (Object) null)) {
            jCoerceAtMost -= 500000;
        }
        String lowerCase = media.getUrl().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        boolean z = true;
        boolean z2 = StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_a", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/audio/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "audio.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "audio_", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "&p=stream_a", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "?p=stream_a", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/mp4a/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/aud/mp4a/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/aac/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/opus/", false, 2, (Object) null);
        if (z2) {
            jCoerceAtMost -= DashMediaSource.MIN_LIVE_DEFAULT_START_POSITION_US;
        }
        if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "&p=stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "?p=stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/avc1/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/vid/avc1/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/hvc1/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/hev1/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/vp09/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/pl/av01/", false, 2, (Object) null)) {
            z = false;
        }
        if (z) {
            jCoerceAtMost -= SilenceSkippingAudioProcessor.DEFAULT_MAX_SILENCE_TO_KEEP_DURATION_US;
        }
        if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "master.m3u8", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/master.", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "master.txt", false, 2, (Object) null) && !UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(media.getSource()) && !Intrinsics.areEqual(media.getSource(), "pornhub_scan") && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "virtual_master", false, 2, (Object) null) && ((!StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_v", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_a", false, 2, (Object) null)) && (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "ciner.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/vodhls/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "index-", false, 2, (Object) null) || !StringsKt.contains$default((CharSequence) str2, (CharSequence) ".m3u8", false, 2, (Object) null)))) {
            j4 = (Intrinsics.areEqual(media.getSource(), "segment_deduced") || z || z2 || !(StringsKt.contains$default((CharSequence) str2, (CharSequence) "playlist.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "index.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/mh/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/mm/", false, 2, (Object) null))) ? 3000000L : SilenceSkippingAudioProcessor.DEFAULT_MINIMUM_SILENCE_DURATION_US;
            if (media.getDurationSec() >= 300) {
                jCoerceAtMost = jCoerceAtMost + 500000 + (RangesKt.coerceAtMost(media.getDurationSec(), 10000L) * 10);
            }
            formatType = media.getFormatType();
            iHashCode = formatType.hashCode();
            if (iHashCode != 71631) {
                if (iHashCode != 76529) {
                    if (iHashCode == 2090898 && formatType.equals("DASH")) {
                        j3 = 40000;
                        j = jCoerceAtMost + j3;
                    } else {
                        j = jCoerceAtMost + 10000;
                    }
                } else if (formatType.equals("MP4")) {
                    j3 = 20000;
                    j = jCoerceAtMost + j3;
                } else {
                    j = jCoerceAtMost + 10000;
                }
            } else if (formatType.equals("HLS")) {
                j = jCoerceAtMost + 50000;
            } else {
                j = jCoerceAtMost + 10000;
            }
            if (media.isLikelyMainContent()) {
                j += 30000;
            }
            String lowerCase2 = (media.getResolution() + " " + media.getUrl()).toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            str = lowerCase2;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "2160", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "4k", false, 2, (Object) null)) {
                j += 50000;
            } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "1080", false, 2, (Object) null)) {
                j += 30000;
            } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "720", false, 2, (Object) null)) {
                j += 10000;
            } else {
                if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "480", false, 2, (Object) null)) {
                    j2 = StringsKt.contains$default((CharSequence) str, (CharSequence) "360", false, 2, (Object) null) ? 1000L : 4000L;
                }
                j += j2;
            }
            if (Intrinsics.areEqual(media.getSource(), "segment_deduced")) {
                return j - 1500000;
            }
            return j;
        }
        jCoerceAtMost += j4;
        if (media.getDurationSec() >= 300) {
            jCoerceAtMost = jCoerceAtMost + 500000 + (RangesKt.coerceAtMost(media.getDurationSec(), 10000L) * 10);
        }
        formatType = media.getFormatType();
        iHashCode = formatType.hashCode();
        if (iHashCode != 71631) {
            if (iHashCode != 76529) {
                if (iHashCode == 2090898) {
                    j3 = 40000;
                    j = jCoerceAtMost + j3;
                }
                j = jCoerceAtMost + 10000;
            } else if (formatType.equals("MP4")) {
                j = jCoerceAtMost + 10000;
            } else {
                j3 = 20000;
                j = jCoerceAtMost + j3;
            }
        } else if (formatType.equals("HLS")) {
            j = jCoerceAtMost + 50000;
        } else {
            j = jCoerceAtMost + 10000;
        }
        if (media.isLikelyMainContent()) {
            j += 30000;
        }
        String lowerCase3 = (media.getResolution() + " " + media.getUrl()).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        str = lowerCase3;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "2160", false, 2, (Object) null)) {
            j += 50000;
        } else {
            j += 50000;
        }
        if (Intrinsics.areEqual(media.getSource(), "segment_deduced")) {
            return j - 1500000;
        }
        return j;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SniffedMedia selectBestMedia(List<SniffedMedia> candidates) {
        Object next = null;
        if (candidates.isEmpty()) {
            return null;
        }
        Iterator it = CollectionsKt.reversed(candidates).iterator();
        if (it.hasNext()) {
            next = it.next();
            if (it.hasNext()) {
                long jScoreMediaCandidate = scoreMediaCandidate((SniffedMedia) next);
                do {
                    Object next2 = it.next();
                    long jScoreMediaCandidate2 = scoreMediaCandidate((SniffedMedia) next2);
                    if (jScoreMediaCandidate < jScoreMediaCandidate2) {
                        next = next2;
                        jScoreMediaCandidate = jScoreMediaCandidate2;
                    }
                } while (it.hasNext());
            }
        }
        return (SniffedMedia) next;
    }

    private final boolean isConfidentMedia(SniffedMedia media) {
        return (media == null || media.isAdOrPreview() || (!media.isValidated() && !UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(media.getSource()) && media.getDurationSec() < 300)) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void triggerOnPageVideoScan(BrowserTab tab) {
        if (tab == null) {
            return;
        }
        GhostGeckoRuntimeManager.INSTANCE.triggerMediaScan();
        GeckoView geckoView = tab.getGeckoView();
        TapTargetCoords lastTapTarget = tab.getLastTapTarget();
        if (lastTapTarget != null && lastTapTarget.getVw() > 0.0f && lastTapTarget.getVh() > 0.0f) {
            Integer numValueOf = Integer.valueOf(geckoView.getWidth());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            float fIntValue = numValueOf != null ? numValueOf.intValue() : 1280.0f;
            Integer numValueOf2 = Integer.valueOf(geckoView.getHeight());
            Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
            float fIntValue2 = num != null ? num.intValue() : 720.0f;
            float fCoerceIn = RangesKt.coerceIn((lastTapTarget.getX() / lastTapTarget.getVw()) * fIntValue, 10.0f, fIntValue - 10.0f);
            float fCoerceIn2 = RangesKt.coerceIn((lastTapTarget.getY() / lastTapTarget.getVh()) * fIntValue2, 10.0f, fIntValue2 - 10.0f);
            try {
                Result.Companion companion = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment = this;
                long jUptimeMillis = SystemClock.uptimeMillis();
                MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, fCoerceIn, fCoerceIn2, 0);
                motionEventObtain.setSource(InputDeviceCompat.SOURCE_TOUCHSCREEN);
                MotionEvent motionEventObtain2 = MotionEvent.obtain(jUptimeMillis, jUptimeMillis + 45, 1, fCoerceIn, fCoerceIn2, 0);
                motionEventObtain2.setSource(InputDeviceCompat.SOURCE_TOUCHSCREEN);
                geckoView.dispatchTouchEvent(motionEventObtain);
                geckoView.dispatchTouchEvent(motionEventObtain2);
                motionEventObtain.recycle();
                motionEventObtain2.recycle();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<String, String> mergeIframeResolveHeaders(Map<String, String> baseHeaders, Map<String, String> detectedHeaders, String parentUrl) {
        Object next;
        String str;
        LinkedHashMap linkedHashMap = new LinkedHashMap(baseHeaders.size() + detectedHeaders.size() + 1);
        linkedHashMap.putAll(baseHeaders);
        for (Map.Entry<String, String> entry : detectedHeaders.entrySet()) {
            final String key = entry.getKey();
            String value = entry.getValue();
            if (!StringsKt.isBlank(value)) {
                if (StringsKt.equals(key, HttpHeaders.COOKIE, true) || StringsKt.equals(key, "User-Agent", true) || StringsKt.equals(key, HttpHeaders.ORIGIN, true)) {
                    Set setKeySet = linkedHashMap.keySet();
                    Intrinsics.checkNotNullExpressionValue(setKeySet, "<get-keys>(...)");
                    CollectionsKt.removeAll(setKeySet, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda72
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return Boolean.valueOf(WebBrowserFragment.mergeIframeResolveHeaders$lambda$0(key, (String) obj));
                        }
                    });
                    linkedHashMap.put(key, value);
                } else {
                    Set setKeySet2 = linkedHashMap.keySet();
                    Intrinsics.checkNotNullExpressionValue(setKeySet2, "<get-keys>(...)");
                    Set set = setKeySet2;
                    if (!(set instanceof Collection) || !set.isEmpty()) {
                        Iterator it = set.iterator();
                        do {
                            if (it.hasNext()) {
                            }
                        } while (!StringsKt.equals((String) it.next(), key, true));
                    }
                    linkedHashMap.put(key, value);
                    break;
                }
            }
        }
        String str2 = null;
        if (StringsKt.isBlank(parentUrl) || Intrinsics.areEqual(parentUrl, "about:blank")) {
            parentUrl = null;
        }
        if (parentUrl != null) {
            Set setKeySet3 = linkedHashMap.keySet();
            Intrinsics.checkNotNullExpressionValue(setKeySet3, "<get-keys>(...)");
            CollectionsKt.removeAll(setKeySet3, new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda73
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(WebBrowserFragment.mergeIframeResolveHeaders$lambda$3((String) obj));
                }
            });
            Iterator<T> it2 = detectedHeaders.entrySet().iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
            Map.Entry entry2 = (Map.Entry) next;
            if (entry2 != null && (str = (String) entry2.getValue()) != null && !StringsKt.isBlank(str) && !Intrinsics.areEqual(str, "about:blank")) {
                str2 = str;
            }
            LinkedHashMap linkedHashMap2 = linkedHashMap;
            if (str2 != null) {
                parentUrl = str2;
            }
            linkedHashMap2.put(HttpHeaders.REFERER, parentUrl);
        }
        return linkedHashMap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean mergeIframeResolveHeaders$lambda$0(String str, String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.equals(it, str, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean mergeIframeResolveHeaders$lambda$3(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.equals(it, HttpHeaders.REFERER, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isUsableNativeCandidate(ResolvedStreamCandidate candidate) {
        if (candidate == null || StringsKt.isBlank(candidate.getStreamUrl())) {
            return false;
        }
        UnifiedNetworkInterceptor unifiedNetworkInterceptor = UnifiedNetworkInterceptor.INSTANCE;
        String lowerCase = candidate.getStreamUrl().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return !unifiedNetworkInterceptor.isAdOrPreviewMediaUrl(lowerCase);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object tryResolveNativeForCurrentTab(String str, Continuation<? super ResolvedStreamCandidate> continuation) {
        if (this.bypassNativeResolvers) {
            return null;
        }
        Map<String, String> mapBuildBrowserPlayerHeaders = buildBrowserPlayerHeaders(str);
        String detectedPlayerIframeUrl = getDetectedPlayerIframeUrl();
        BrowserTab currentTab = getCurrentTab();
        Map<String, String> detectedPlayerIframeHeaders = currentTab != null ? currentTab.getDetectedPlayerIframeHeaders() : null;
        if (detectedPlayerIframeHeaders == null) {
            detectedPlayerIframeHeaders = MapsKt.emptyMap();
        }
        return BuildersKt.withContext(Dispatchers.getIO(), new C07472(detectedPlayerIframeUrl, this, mapBuildBrowserPlayerHeaders, detectedPlayerIframeHeaders, str, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$tryResolveNativeForCurrentTab$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ResolvedStreamCandidate;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$tryResolveNativeForCurrentTab$2", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07472 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ResolvedStreamCandidate>, Object> {
        final /* synthetic */ Map<String, String> $browserHeaders;
        final /* synthetic */ String $currentUrl;
        final /* synthetic */ Map<String, String> $detectedIframeHeaders;
        final /* synthetic */ String $ifUrl;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07472(String str, WebBrowserFragment webBrowserFragment, Map<String, String> map, Map<String, String> map2, String str2, Continuation<? super C07472> continuation) {
            super(2, continuation);
            this.$ifUrl = str;
            this.this$0 = webBrowserFragment;
            this.$browserHeaders = map;
            this.$detectedIframeHeaders = map2;
            this.$currentUrl = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07472(this.$ifUrl, this.this$0, this.$browserHeaders, this.$detectedIframeHeaders, this.$currentUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ResolvedStreamCandidate> continuation) {
            return ((C07472) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String str = this.$ifUrl;
            if (str != null && !StringsKt.isBlank(str)) {
                ResolvedStreamCandidate resolvedStreamCandidateTryResolveNativeSync = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$ifUrl, this.this$0.mergeIframeResolveHeaders(this.$browserHeaders, this.$detectedIframeHeaders, this.$currentUrl));
                if (this.this$0.isUsableNativeCandidate(resolvedStreamCandidateTryResolveNativeSync)) {
                    return resolvedStreamCandidateTryResolveNativeSync;
                }
            }
            ResolvedStreamCandidate resolvedStreamCandidateTryResolveNativeSync2 = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$currentUrl, this.$browserHeaders);
            if (resolvedStreamCandidateTryResolveNativeSync2 == null || !this.this$0.isUsableNativeCandidate(resolvedStreamCandidateTryResolveNativeSync2)) {
                return null;
            }
            return resolvedStreamCandidateTryResolveNativeSync2;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void tryResolveDetectedIframeAsync$default(WebBrowserFragment webBrowserFragment, String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        webBrowserFragment.tryResolveDetectedIframeAsync(str, str2, map);
    }

    private final void tryResolveDetectedIframeAsync(String iframeUrl, String parentUrl, Map<String, String> detectedHeaders) {
        Object objM11376constructorimpl;
        if (this.bypassNativeResolvers) {
            Log.d(this.TAG, "⏩ [BypassNative] Özel çözücüler devre dışı (Gecko fallback modu), doğrudan canlı tarayıcı koklayıcısı bekleniyor: " + iframeUrl);
            return;
        }
        String string = StringsKt.trim((CharSequence) iframeUrl).toString();
        if (StringsKt.isBlank(string)) {
            return;
        }
        BrowserTab browserTabFindMatchingTab = findMatchingTab(parentUrl, parentUrl);
        if (browserTabFindMatchingTab == null && (browserTabFindMatchingTab = getCurrentTab()) == null) {
            return;
        }
        BrowserTab browserTab = browserTabFindMatchingTab;
        if (!browserTab.getAttemptedNativeIframes().contains(string) && resolvingIframes.add(string)) {
            browserTab.getAttemptedNativeIframes().add(string);
            long pageSessionId = browserTab.getPageSessionId();
            try {
                Result.Companion companion = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment = this;
                LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                objM11376constructorimpl = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            LifecycleCoroutineScope lifecycleScope = (LifecycleCoroutineScope) objM11376constructorimpl;
            if (lifecycleScope == null) {
                lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
            }
            BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getIO(), null, new C07461(parentUrl, detectedHeaders, string, browserTab, pageSessionId, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$tryResolveDetectedIframeAsync$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$tryResolveDetectedIframeAsync$1", f = "WebBrowserFragment.kt", i = {0, 0}, l = {4505}, m = "invokeSuspend", n = {"headers", "candidate"}, s = {"L$0", "L$1"}, v = 1)
    static final class C07461 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $capturedSessionId;
        final /* synthetic */ String $cleanIframe;
        final /* synthetic */ Map<String, String> $detectedHeaders;
        final /* synthetic */ String $parentUrl;
        final /* synthetic */ BrowserTab $targetTab;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07461(String str, Map<String, String> map, String str2, BrowserTab browserTab, long j, Continuation<? super C07461> continuation) {
            super(2, continuation);
            this.$parentUrl = str;
            this.$detectedHeaders = map;
            this.$cleanIframe = str2;
            this.$targetTab = browserTab;
            this.$capturedSessionId = j;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07461(this.$parentUrl, this.$detectedHeaders, this.$cleanIframe, this.$targetTab, this.$capturedSessionId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07461) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v19, types: [T, com.gunes.tv.ResolvedStreamCandidate] */
        /* JADX WARN: Type inference failed for: r1v5, types: [T, com.gunes.tv.ResolvedStreamCandidate] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
                    Map mapBuildBrowserPlayerHeaders = webBrowserFragment.buildBrowserPlayerHeaders(this.$parentUrl);
                    Map<String, String> detectedPlayerIframeHeaders = this.$detectedHeaders;
                    BrowserTab browserTab = this.$targetTab;
                    if (detectedPlayerIframeHeaders.isEmpty()) {
                        detectedPlayerIframeHeaders = browserTab.getDetectedPlayerIframeHeaders();
                    }
                    Map<String, String> mapMergeIframeResolveHeaders = webBrowserFragment.mergeIframeResolveHeaders(mapBuildBrowserPlayerHeaders, detectedPlayerIframeHeaders, this.$parentUrl);
                    Ref.ObjectRef objectRef = new Ref.ObjectRef();
                    objectRef.element = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$cleanIframe, mapMergeIframeResolveHeaders);
                    if (!WebBrowserFragment.this.isUsableNativeCandidate((ResolvedStreamCandidate) objectRef.element) && !StringsKt.isBlank(this.$parentUrl) && !Intrinsics.areEqual(this.$parentUrl, "about:blank")) {
                        objectRef.element = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$parentUrl, mapMergeIframeResolveHeaders);
                    }
                    if (WebBrowserFragment.this.isUsableNativeCandidate((ResolvedStreamCandidate) objectRef.element) && objectRef.element != 0) {
                        this.L$0 = SpillingKt.nullOutSpilledVariable(mapMergeIframeResolveHeaders);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(objectRef);
                        this.label = 1;
                        if (BuildersKt.withContext(Dispatchers.getMain(), new C01871(WebBrowserFragment.this, this.$targetTab, this.$capturedSessionId, objectRef, null), this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                WebBrowserFragment.resolvingIframes.remove(this.$cleanIframe);
                return Unit.INSTANCE;
            } catch (Throwable th) {
                WebBrowserFragment.resolvingIframes.remove(this.$cleanIframe);
                throw th;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$tryResolveDetectedIframeAsync$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$tryResolveDetectedIframeAsync$1$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01871 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<ResolvedStreamCandidate> $candidate;
            final /* synthetic */ long $capturedSessionId;
            final /* synthetic */ BrowserTab $targetTab;
            int label;
            final /* synthetic */ WebBrowserFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01871(WebBrowserFragment webBrowserFragment, BrowserTab browserTab, long j, Ref.ObjectRef<ResolvedStreamCandidate> objectRef, Continuation<? super C01871> continuation) {
                super(2, continuation);
                this.this$0 = webBrowserFragment;
                this.$targetTab = browserTab;
                this.$capturedSessionId = j;
                this.$candidate = objectRef;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01871(this.this$0, this.$targetTab, this.$capturedSessionId, this.$candidate, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01871) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.isAdded() && this.$targetTab.getPageSessionId() == this.$capturedSessionId) {
                    Log.i(this.this$0.TAG, "⚡ [GeckoBrowser] Tespit edilen player iframe native pipeline ile çözüldü (" + this.$candidate.element.getResolverId() + "): " + StringsKt.take(this.$candidate.element.getStreamUrl(), 150));
                    WebBrowserFragment.addSniffedMedia$default(this.this$0, this.$candidate.element.getStreamUrl(), this.$candidate.element.getHeaders(), this.$candidate.element.getResolverId(), 0, null, null, this.$targetTab, 56, null);
                    for (IframeVideoExtractor.ExtractedSubtitle extractedSubtitle : this.$candidate.element.getSubtitles()) {
                        this.this$0.addSniffedSubtitle(extractedSubtitle.getUrl(), extractedSubtitle.getLabel(), extractedSubtitle.getLanguage(), this.$targetTab);
                    }
                    if (Intrinsics.areEqual(this.$targetTab, this.this$0.getCurrentTab())) {
                        this.this$0.updatePlayButtonState();
                    }
                    return Unit.INSTANCE;
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isPassiveUnverifiedGuess(SniffedMedia media) {
        if (media.isValidated()) {
            return false;
        }
        String lowerCase = media.getSource().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return Intrinsics.areEqual(lowerCase, "schema_video_object") || StringsKt.startsWith$default(lowerCase, "passive_script", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "unpacked_script", false, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:19:0x002e  */
    /* JADX WARN: Code duplicated, block: B:55:0x00f7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00f9  */
    /* JADX WARN: Instruction removed from duplicated block: B:56:0x00f9, please report this as an issue */
    public final void handlePlayInPlayerClick() {
        String url;
        String title;
        Object objM11376constructorimpl;
        String detectedPlayerIframeUrl;
        if (this.isPlayerTriggerInProgress) {
            return;
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null || (url = currentTab.getUrl()) == null) {
            url = "";
        }
        String str = url;
        BrowserTab currentTab2 = getCurrentTab();
        if (currentTab2 == null || (title = currentTab2.getTitle()) == null) {
            title = "Web Video";
        } else {
            if (StringsKt.isBlank(title)) {
                title = null;
            }
            if (title == null) {
                title = "Web Video";
            }
        }
        String str2 = title;
        CopyOnWriteArrayList<SniffedMedia> sniffedVideoUrls = getSniffedVideoUrls();
        ArrayList arrayList = new ArrayList();
        for (Object obj : sniffedVideoUrls) {
            if (!((SniffedMedia) obj).isAdOrPreview()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        SniffedMedia sniffedMediaSelectBestMedia = selectBestMedia(arrayList2);
        if (sniffedMediaSelectBestMedia != null && !TurkuvazResolver.INSTANCE.isUnsignedAtvDaionManifestUrl(sniffedMediaSelectBestMedia.getUrl()) && !isPassiveUnverifiedGuess(sniffedMediaSelectBestMedia)) {
            if (!sniffedMediaSelectBestMedia.isValidated() && !UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(sniffedMediaSelectBestMedia.getSource()) && sniffedMediaSelectBestMedia.getDurationSec() < 300 && !isHlsUrl(sniffedMediaSelectBestMedia.getUrl())) {
                String lowerCase = sniffedMediaSelectBestMedia.getUrl().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String str3 = lowerCase;
                if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/nl.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/nm.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "stream.php", false, 2, (Object) null) || Intrinsics.areEqual(sniffedMediaSelectBestMedia.getSource(), "pornhub_scan")) {
                    if (sniffedMediaSelectBestMedia != null) {
                        Log.d(this.TAG, "🚀 En iyi ana akış çözümlenip başlatılıyor (" + sniffedMediaSelectBestMedia.getSource() + "): " + StringsKt.take(sniffedMediaSelectBestMedia.getUrl(), 150));
                        launchResolvedPlayer(sniffedMediaSelectBestMedia.getUrl(), str2, sniffedMediaSelectBestMedia.getHeaders(), getSniffedSubtitles());
                        return;
                    }
                }
            } else if (sniffedMediaSelectBestMedia != null) {
                Log.d(this.TAG, "🚀 En iyi ana akış çözümlenip başlatılıyor (" + sniffedMediaSelectBestMedia.getSource() + "): " + StringsKt.take(sniffedMediaSelectBestMedia.getUrl(), 150));
                launchResolvedPlayer(sniffedMediaSelectBestMedia.getUrl(), str2, sniffedMediaSelectBestMedia.getHeaders(), getSniffedSubtitles());
                return;
            }
        }
        String strExtractYouTubeVideoId = extractYouTubeVideoId(str);
        if (strExtractYouTubeVideoId != null && arrayList2.isEmpty()) {
            Log.d(this.TAG, "▶️ YouTube videosu tespit edildi (" + strExtractYouTubeVideoId + "), YouTubePlayerFragment başlatılıyor");
            openYouTubePlayer$default(this, strExtractYouTubeVideoId, null, null, null, 14, null);
            return;
        }
        IframeVideoExtractor.ExtractionResult.Success cachedStream = IframeResolverPipeline.INSTANCE.getCachedStream(str);
        if (cachedStream == null) {
            BrowserTab currentTab3 = getCurrentTab();
            cachedStream = (currentTab3 == null || (detectedPlayerIframeUrl = currentTab3.getDetectedPlayerIframeUrl()) == null) ? null : IframeResolverPipeline.INSTANCE.getCachedStream(detectedPlayerIframeUrl);
        }
        if (cachedStream != null) {
            Log.d(this.TAG, "⚡ [Tier 0 Cache] Önbellekten video doğrudan başlatılıyor: " + StringsKt.take(cachedStream.getVideoUrl(), 150));
            launchResolvedPlayer(cachedStream.getVideoUrl(), str2, cachedStream.getHeaders(), cachedStream.getSubtitles());
            return;
        }
        this.isPlayerTriggerInProgress = true;
        triggerOnPageVideoScan(getCurrentTab());
        FrameLayout frameLayout = this.layoutExtractingOverlay;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            frameLayout = null;
        }
        frameLayout.setVisibility(0);
        TextView textView = this.tvExtractingSubtitle;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvExtractingSubtitle");
            textView = null;
        }
        textView.setText(getString(R.string.ui_browser_detecting_master_stream));
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        LifecycleCoroutineScope lifecycleScope = (LifecycleCoroutineScope) objM11376constructorimpl;
        if (lifecycleScope == null) {
            lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
        }
        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getMain(), null, new C07391(str, str2, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$handlePlayInPlayerClick$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$handlePlayInPlayerClick$1", f = "WebBrowserFragment.kt", i = {0, 1, 1, 1, 1, 1, 1, 1, 1}, l = {4600, 4631}, m = "invokeSuspend", n = {"targetUrl", "targetUrl", "nativeResult", "initialIframeUrl", "bestPostScan", "postScanVideos", "initialSubCount", "scanStartedAtMs", "maxScanWaitMs"}, s = {"L$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "J$0", "J$1"}, v = 1)
    static final class C07391 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $currentUrl;
        final /* synthetic */ String $pageTitle;
        int I$0;
        long J$0;
        long J$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07391(String str, String str2, Continuation<? super C07391> continuation) {
            super(2, continuation);
            this.$currentUrl = str;
            this.$pageTitle = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07391(this.$currentUrl, this.$pageTitle, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07391) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:18:0x0064  */
        /* JADX WARN: Code duplicated, block: B:35:0x010a  */
        /* JADX WARN: Code duplicated, block: B:81:0x022a  */
        /* JADX WARN: Code restructure failed: missing block: B:20:0x0075, code lost:
        
            if (r5 == r1) goto L78;
         */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:79:0x0221 -> B:80:0x0223). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r24) {
            /*
                Method dump skipped, instruction units count: 961
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment.C07391.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0036  */
    /* JADX WARN: Code duplicated, block: B:73:0x013d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x013f  */
    /* JADX WARN: Instruction removed from duplicated block: B:74:0x013f, please report this as an issue */
    private final void handleDownloadVideoClick() {
        final Context context;
        String url;
        String title;
        Object objM11376constructorimpl;
        String detectedPlayerIframeUrl;
        if (this.isPlayerTriggerInProgress || (context = getContext()) == null) {
            return;
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null || (url = currentTab.getUrl()) == null) {
            url = "";
        }
        BrowserTab currentTab2 = getCurrentTab();
        if (currentTab2 == null || (title = currentTab2.getTitle()) == null) {
            title = "Web Video";
        } else {
            if (StringsKt.isBlank(title)) {
                title = null;
            }
            if (title == null) {
                title = "Web Video";
            }
        }
        String strCleanWebTitle = WebWatchHistoryManager.INSTANCE.cleanWebTitle(title);
        final String str = StringsKt.isBlank(strCleanWebTitle) ? "Web Video" : strCleanWebTitle;
        VideoDownloadManager.DownloadStatus status = VideoDownloadManager.INSTANCE.getStatus(str);
        if ((status instanceof VideoDownloadManager.DownloadStatus.Downloading) || (status instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
            new AlertDialog.Builder(context).setTitle(R.string.ui_browser_download_in_progress_title).setMessage(getString(R.string.ui_browser_download_in_progress_msg_format, str)).setPositiveButton(R.string.ui_browser_cancel_download, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda24
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    WebBrowserFragment.handleDownloadVideoClick$lambda$2(context, str, dialogInterface, i);
                }
            }).setNegativeButton(R.string.ui_browser_download_keep_going, (DialogInterface.OnClickListener) null).show();
            return;
        }
        CopyOnWriteArrayList<SniffedMedia> sniffedVideoUrls = getSniffedVideoUrls();
        ArrayList arrayList = new ArrayList();
        for (Object obj : sniffedVideoUrls) {
            if (!((SniffedMedia) obj).isAdOrPreview()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        SniffedMedia sniffedMediaSelectBestMedia = selectBestMedia(arrayList2);
        if (sniffedMediaSelectBestMedia != null && !TurkuvazResolver.INSTANCE.isUnsignedAtvDaionManifestUrl(sniffedMediaSelectBestMedia.getUrl()) && !isPassiveUnverifiedGuess(sniffedMediaSelectBestMedia)) {
            if (!sniffedMediaSelectBestMedia.isValidated() && !UnifiedNetworkInterceptor.INSTANCE.isTrustedResolverOrConfigSource(sniffedMediaSelectBestMedia.getSource()) && sniffedMediaSelectBestMedia.getDurationSec() < 300 && !isHlsUrl(sniffedMediaSelectBestMedia.getUrl())) {
                String lowerCase = sniffedMediaSelectBestMedia.getUrl().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String str2 = lowerCase;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/nl.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/nm.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".mkv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".webm", false, 2, (Object) null) || Intrinsics.areEqual(sniffedMediaSelectBestMedia.getSource(), "pornhub_scan")) {
                    if (sniffedMediaSelectBestMedia != null) {
                        Log.d(this.TAG, "⬇️ [WebDownload] En iyi ana akış indirme için hazırlanıyor (" + sniffedMediaSelectBestMedia.getSource() + "): " + StringsKt.take(sniffedMediaSelectBestMedia.getUrl(), 150));
                        triggerResolvedDownload(sniffedMediaSelectBestMedia.getUrl(), title, sniffedMediaSelectBestMedia.getHeaders(), getSniffedSubtitles());
                        return;
                    }
                }
            } else if (sniffedMediaSelectBestMedia != null) {
                Log.d(this.TAG, "⬇️ [WebDownload] En iyi ana akış indirme için hazırlanıyor (" + sniffedMediaSelectBestMedia.getSource() + "): " + StringsKt.take(sniffedMediaSelectBestMedia.getUrl(), 150));
                triggerResolvedDownload(sniffedMediaSelectBestMedia.getUrl(), title, sniffedMediaSelectBestMedia.getHeaders(), getSniffedSubtitles());
                return;
            }
        }
        if (extractYouTubeVideoId(url) != null && arrayList2.isEmpty()) {
            Toast.makeText(context, R.string.ui_browser_yt_download_unsupported, 0).show();
            return;
        }
        IframeVideoExtractor.ExtractionResult.Success cachedStream = IframeResolverPipeline.INSTANCE.getCachedStream(url);
        if (cachedStream == null) {
            BrowserTab currentTab3 = getCurrentTab();
            cachedStream = (currentTab3 == null || (detectedPlayerIframeUrl = currentTab3.getDetectedPlayerIframeUrl()) == null) ? null : IframeResolverPipeline.INSTANCE.getCachedStream(detectedPlayerIframeUrl);
        }
        if (cachedStream != null) {
            Log.d(this.TAG, "⬇️ [WebDownload][Tier 0 Cache] Önbellekten indirme başlatılıyor: " + StringsKt.take(cachedStream.getVideoUrl(), 150));
            triggerResolvedDownload(cachedStream.getVideoUrl(), title, cachedStream.getHeaders(), cachedStream.getSubtitles());
            return;
        }
        this.isPlayerTriggerInProgress = true;
        triggerOnPageVideoScan(getCurrentTab());
        FrameLayout frameLayout = this.layoutExtractingOverlay;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            frameLayout = null;
        }
        frameLayout.setVisibility(0);
        TextView textView = this.tvExtractingSubtitle;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvExtractingSubtitle");
            textView = null;
        }
        textView.setText(getString(R.string.ui_browser_download_resolving_link));
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        LifecycleCoroutineScope lifecycleScope = (LifecycleCoroutineScope) objM11376constructorimpl;
        if (lifecycleScope == null) {
            lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
        }
        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getMain(), null, new C07372(url, title, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleDownloadVideoClick$lambda$2(Context context, String str, DialogInterface dialogInterface, int i) {
        VideoDownloadManager.INSTANCE.cancelDownload(context, str);
        Toast.makeText(context, R.string.ui_browser_download_cancelled, 0).show();
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$handleDownloadVideoClick$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$handleDownloadVideoClick$2", f = "WebBrowserFragment.kt", i = {0, 1, 1}, l = {4759, 4767}, m = "invokeSuspend", n = {"targetUrl", "targetUrl", "nativeResult"}, s = {"L$0", "L$0", "L$1"}, v = 1)
    static final class C07372 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $currentUrl;
        final /* synthetic */ String $pageTitle;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07372(String str, String str2, Continuation<? super C07372> continuation) {
            super(2, continuation);
            this.$currentUrl = str;
            this.$pageTitle = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07372(this.$currentUrl, this.$pageTitle, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07372) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:18:0x0048  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            String str2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            FrameLayout frameLayout = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String detectedPlayerIframeUrl = WebBrowserFragment.this.getDetectedPlayerIframeUrl();
                if (detectedPlayerIframeUrl != null) {
                    if (!WebBrowserFragment.this.isValidPlayerIframeCandidate(detectedPlayerIframeUrl, this.$currentUrl)) {
                        detectedPlayerIframeUrl = null;
                    }
                    if (detectedPlayerIframeUrl == null) {
                        detectedPlayerIframeUrl = this.$currentUrl;
                    }
                } else {
                    detectedPlayerIframeUrl = this.$currentUrl;
                }
                this.L$0 = detectedPlayerIframeUrl;
                this.label = 1;
                Object objTryResolveNativeForCurrentTab = WebBrowserFragment.this.tryResolveNativeForCurrentTab(this.$currentUrl, this);
                if (objTryResolveNativeForCurrentTab != coroutine_suspended) {
                    str = detectedPlayerIframeUrl;
                    obj = objTryResolveNativeForCurrentTab;
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                str = (String) this.L$0;
                ResultKt.throwOnFailure(obj);
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str2 = (String) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            if (WebBrowserFragment.this.isAdded() || WebBrowserFragment.this.getView() == null) {
                WebBrowserFragment.this.isPlayerTriggerInProgress = false;
                return Unit.INSTANCE;
            }
            CopyOnWriteArrayList sniffedVideoUrls = WebBrowserFragment.this.getSniffedVideoUrls();
            WebBrowserFragment webBrowserFragment = WebBrowserFragment.this;
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : sniffedVideoUrls) {
                SniffedMedia sniffedMedia = (SniffedMedia) obj2;
                if (!sniffedMedia.isAdOrPreview()) {
                    Intrinsics.checkNotNull(sniffedMedia);
                    if (!webBrowserFragment.isPassiveUnverifiedGuess(sniffedMedia)) {
                        arrayList.add(obj2);
                    }
                }
            }
            SniffedMedia sniffedMediaSelectBestMedia = WebBrowserFragment.this.selectBestMedia(arrayList);
            if (sniffedMediaSelectBestMedia == null) {
                WebBrowserFragment webBrowserFragment2 = WebBrowserFragment.this;
                CopyOnWriteArrayList sniffedVideoUrls2 = webBrowserFragment2.getSniffedVideoUrls();
                WebBrowserFragment webBrowserFragment3 = WebBrowserFragment.this;
                ArrayList arrayList2 = new ArrayList();
                for (Object obj3 : sniffedVideoUrls2) {
                    SniffedMedia sniffedMedia2 = (SniffedMedia) obj3;
                    String lowerCase = sniffedMedia2.getUrl().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (!webBrowserFragment3.isAdOrPreviewMediaUrl(lowerCase)) {
                        Intrinsics.checkNotNull(sniffedMedia2);
                        if (!webBrowserFragment3.isPassiveUnverifiedGuess(sniffedMedia2)) {
                            arrayList2.add(obj3);
                        }
                    }
                }
                sniffedMediaSelectBestMedia = webBrowserFragment2.selectBestMedia(arrayList2);
            }
            if (sniffedMediaSelectBestMedia == null || (sniffedMediaSelectBestMedia.getDurationSec() < 300 && sniffedMediaSelectBestMedia.isAdOrPreview())) {
                String detectedPlayerIframeUrl2 = WebBrowserFragment.this.getDetectedPlayerIframeUrl();
                if (detectedPlayerIframeUrl2 != null) {
                    if (!WebBrowserFragment.this.isValidPlayerIframeCandidate(detectedPlayerIframeUrl2, this.$currentUrl)) {
                        detectedPlayerIframeUrl2 = null;
                    }
                    if (detectedPlayerIframeUrl2 != null) {
                        str2 = detectedPlayerIframeUrl2;
                    }
                }
                if (!StringsKt.isBlank(str2) && !Intrinsics.areEqual(str2, "about:blank") && !WebBrowserFragment.INSTANCE.isHomePage(str2)) {
                    FrameLayout frameLayout2 = WebBrowserFragment.this.layoutExtractingOverlay;
                    if (frameLayout2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
                    } else {
                        frameLayout = frameLayout2;
                    }
                    frameLayout.setVisibility(8);
                    WebBrowserFragment.this.isPlayerTriggerInProgress = false;
                    Log.d(WebBrowserFragment.this.TAG, "⬇️ [WebDownload] Iframe indirme çözümleyiciye geçiliyor: " + str2);
                    Map mutableMap = MapsKt.toMutableMap(WebBrowserFragment.this.buildBrowserPlayerHeaders(this.$currentUrl));
                    mutableMap.put(HttpHeaders.REFERER, this.$currentUrl);
                    WebBrowserFragment.this.launchIframeDownload(str2, this.$pageTitle, mutableMap);
                } else if (sniffedMediaSelectBestMedia != null) {
                    WebBrowserFragment.this.triggerResolvedDownload(sniffedMediaSelectBestMedia.getUrl(), this.$pageTitle, sniffedMediaSelectBestMedia.getHeaders(), WebBrowserFragment.this.getSniffedSubtitles());
                } else {
                    FrameLayout frameLayout3 = WebBrowserFragment.this.layoutExtractingOverlay;
                    if (frameLayout3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
                    } else {
                        frameLayout = frameLayout3;
                    }
                    frameLayout.setVisibility(8);
                    WebBrowserFragment.this.isPlayerTriggerInProgress = false;
                    Toast.makeText(WebBrowserFragment.this.requireContext(), R.string.ui_browser_download_no_stream, 0).show();
                }
                return Unit.INSTANCE;
            }
            Log.d(WebBrowserFragment.this.TAG, "⬇️ [WebDownload] Tarama sonrası bulunan akış indirmeye yönlendiriliyor: " + StringsKt.take(sniffedMediaSelectBestMedia.getUrl(), 150));
            WebBrowserFragment.this.triggerResolvedDownload(sniffedMediaSelectBestMedia.getUrl(), this.$pageTitle, sniffedMediaSelectBestMedia.getHeaders(), WebBrowserFragment.this.getSniffedSubtitles());
            return Unit.INSTANCE;
            ResolvedStreamCandidate resolvedStreamCandidate = (ResolvedStreamCandidate) obj;
            if (resolvedStreamCandidate != null && !StringsKt.isBlank(resolvedStreamCandidate.getStreamUrl())) {
                Log.i(WebBrowserFragment.this.TAG, "⬇️ [WebDownload][Native Pipeline] İndirme akışı çözüldü (" + resolvedStreamCandidate.getResolverId() + "): " + StringsKt.take(resolvedStreamCandidate.getStreamUrl(), 150));
                WebBrowserFragment.this.triggerResolvedDownload(resolvedStreamCandidate.getStreamUrl(), this.$pageTitle, resolvedStreamCandidate.getHeaders(), resolvedStreamCandidate.getSubtitles());
                return Unit.INSTANCE;
            }
            this.L$0 = str;
            this.L$1 = SpillingKt.nullOutSpilledVariable(resolvedStreamCandidate);
            this.label = 2;
            if (DelayKt.delay(1200L, this) != coroutine_suspended) {
                str2 = str;
                if (WebBrowserFragment.this.isAdded()) {
                }
                WebBrowserFragment.this.isPlayerTriggerInProgress = false;
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void triggerResolvedDownload$default(WebBrowserFragment webBrowserFragment, String str, String str2, Map map, List list, int i, Object obj) {
        if ((i & 8) != 0) {
            list = CollectionsKt.emptyList();
        }
        webBrowserFragment.triggerResolvedDownload(str, str2, map, list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void triggerResolvedDownload(String rawUrl, String pageTitle, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
        Object objM11376constructorimpl;
        String title = pageTitle;
        FragmentActivity activity = getActivity();
        TextView textView = null;
        FrameLayout frameLayout = null;
        FrameLayout frameLayout2 = null;
        TextView textView2 = null;
        if (activity == null) {
            FrameLayout frameLayout3 = this.layoutExtractingOverlay;
            if (frameLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout = frameLayout3;
            }
            frameLayout.setVisibility(8);
            this.isPlayerTriggerInProgress = false;
            return;
        }
        Context context = getContext();
        if (context == null) {
            FrameLayout frameLayout4 = this.layoutExtractingOverlay;
            if (frameLayout4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout2 = frameLayout4;
            }
            frameLayout2.setVisibility(8);
            this.isPlayerTriggerInProgress = false;
            return;
        }
        WebWatchHistoryManager.Companion companion = WebWatchHistoryManager.INSTANCE;
        if (StringsKt.isBlank(title) || Intrinsics.areEqual(title, "Web Video")) {
            title = null;
        }
        if (title == null) {
            BrowserTab currentTab = getCurrentTab();
            title = currentTab != null ? currentTab.getTitle() : null;
        }
        String strCleanWebTitle = companion.cleanWebTitle(title);
        String str = StringsKt.isBlank(strCleanWebTitle) ? "Web Video" : strCleanWebTitle;
        List listPlus = CollectionsKt.plus((Collection) subtitles, (Iterable) getSniffedSubtitles());
        HashSet hashSet = new HashSet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : listPlus) {
            if (hashSet.add(((IframeVideoExtractor.ExtractedSubtitle) obj).getUrl())) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        BrowserTab currentTab2 = getCurrentTab();
        String posterUrl = currentTab2 != null ? currentTab2.getPosterUrl() : null;
        String lowerCase = rawUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        try {
            Result.Companion companion2 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
        } catch (Throwable th) {
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        LifecycleCoroutineScope lifecycleScope = (LifecycleCoroutineScope) objM11376constructorimpl;
        if (lifecycleScope == null) {
            lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
        }
        if (isHlsUrl(rawUrl)) {
            triggerResolvedDownload$dispatchDownload(this, activity, context, str, arrayList2, headers, posterUrl, rawUrl);
            return;
        }
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".webm", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".mkv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "dt-switch.akamaized.net", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "dt-vod-beinsports", false, 2, (Object) null)) {
            FrameLayout frameLayout5 = this.layoutExtractingOverlay;
            if (frameLayout5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
                frameLayout5 = null;
            }
            frameLayout5.setVisibility(0);
            TextView textView3 = this.tvExtractingSubtitle;
            if (textView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvExtractingSubtitle");
            } else {
                textView = textView3;
            }
            textView.setText(getString(R.string.ui_browser_download_preparing_link));
            BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getMain(), null, new C07441(lowerCase, rawUrl, headers, this, activity, context, str, arrayList2, posterUrl, null), 2, null);
            return;
        }
        FrameLayout frameLayout6 = this.layoutExtractingOverlay;
        if (frameLayout6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            frameLayout6 = null;
        }
        frameLayout6.setVisibility(0);
        TextView textView4 = this.tvExtractingSubtitle;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvExtractingSubtitle");
        } else {
            textView2 = textView4;
        }
        textView2.setText(getString(R.string.ui_browser_download_resolving_qualities));
        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getMain(), null, new C07452(rawUrl, headers, context, activity, str, arrayList2, posterUrl, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void triggerResolvedDownload$dispatchDownload(final WebBrowserFragment webBrowserFragment, FragmentActivity fragmentActivity, Context context, String str, List<IframeVideoExtractor.ExtractedSubtitle> list, Map<String, String> map, String str2, String str3) {
        FrameLayout frameLayout = webBrowserFragment.layoutExtractingOverlay;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            frameLayout = null;
        }
        frameLayout.setVisibility(8);
        webBrowserFragment.isPlayerTriggerInProgress = false;
        webBrowserFragment.pauseAllWebMediaKeepTabsActive();
        View view = webBrowserFragment.getView();
        if (view != null) {
            view.postDelayed(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda28
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.triggerResolvedDownload$dispatchDownload$lambda$6(this.f$0);
                }
            }, 800L);
        }
        if (!webBrowserFragment.isAdded() || fragmentActivity.isFinishing() || fragmentActivity.isDestroyed()) {
            return;
        }
        Toast.makeText(context, webBrowserFragment.getString(R.string.ui_browser_download_preparing_format, str), 0).show();
        Log.i(webBrowserFragment.TAG, "⬇️ [WebDownload] VideoDownloadManager çağrılıyor: title=" + str + ", url=" + StringsKt.take(str3, 150) + ", subs=" + list.size());
        VideoDownloadManager.INSTANCE.prepareAndPromptDownload(fragmentActivity, str, str3, map, list, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void triggerResolvedDownload$dispatchDownload$lambda$6(WebBrowserFragment webBrowserFragment) {
        if (webBrowserFragment.isAdded()) {
            webBrowserFragment.pauseAllWebMediaKeepTabsActive();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$1", f = "WebBrowserFragment.kt", i = {}, l = {4863}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07441 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ FragmentActivity $act;
        final /* synthetic */ String $cleanTitle;
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $combinedSubtitles;
        final /* synthetic */ Context $ctx;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $lower;
        final /* synthetic */ String $poster;
        final /* synthetic */ String $rawUrl;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07441(String str, String str2, Map<String, String> map, WebBrowserFragment webBrowserFragment, FragmentActivity fragmentActivity, Context context, String str3, List<IframeVideoExtractor.ExtractedSubtitle> list, String str4, Continuation<? super C07441> continuation) {
            super(2, continuation);
            this.$lower = str;
            this.$rawUrl = str2;
            this.$headers = map;
            this.this$0 = webBrowserFragment;
            this.$act = fragmentActivity;
            this.$ctx = context;
            this.$cleanTitle = str3;
            this.$combinedSubtitles = list;
            this.$poster = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07441(this.$lower, this.$rawUrl, this.$headers, this.this$0, this.$act, this.$ctx, this.$cleanTitle, this.$combinedSubtitles, this.$poster, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07441) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1(this.$lower, this.$rawUrl, this.$headers, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            WebBrowserFragment.triggerResolvedDownload$dispatchDownload(this.this$0, this.$act, this.$ctx, this.$cleanTitle, this.$combinedSubtitles, this.$headers, this.$poster, (String) obj);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$2", f = "WebBrowserFragment.kt", i = {0}, l = {4897}, m = "invokeSuspend", n = {"knownQualities"}, s = {"L$0"}, v = 1)
    static final class C07452 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ FragmentActivity $act;
        final /* synthetic */ String $cleanTitle;
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $combinedSubtitles;
        final /* synthetic */ Context $ctx;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $poster;
        final /* synthetic */ String $rawUrl;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07452(String str, Map<String, String> map, Context context, FragmentActivity fragmentActivity, String str2, List<IframeVideoExtractor.ExtractedSubtitle> list, String str3, Continuation<? super C07452> continuation) {
            super(2, continuation);
            this.$rawUrl = str;
            this.$headers = map;
            this.$ctx = context;
            this.$act = fragmentActivity;
            this.$cleanTitle = str2;
            this.$combinedSubtitles = list;
            this.$poster = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07452(this.$rawUrl, this.$headers, this.$ctx, this.$act, this.$cleanTitle, this.$combinedSubtitles, this.$poster, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07452) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String playUrl;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                CopyOnWriteArrayList sniffedVideoUrls = WebBrowserFragment.this.getSniffedVideoUrls();
                ArrayList<SniffedMedia> arrayList = new ArrayList();
                for (Object obj2 : sniffedVideoUrls) {
                    if (!((SniffedMedia) obj2).isAdOrPreview()) {
                        arrayList.add(obj2);
                    }
                }
                for (SniffedMedia sniffedMedia : arrayList) {
                    String lowerCase = (sniffedMedia.getResolution() + " " + sniffedMedia.getUrl()).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String str = lowerCase;
                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) "1080", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("1080p", sniffedMedia.getUrl());
                    } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "720", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("720p", sniffedMedia.getUrl());
                    } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "480", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("480p", sniffedMedia.getUrl());
                    } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "360", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("360p", sniffedMedia.getUrl());
                    }
                }
                this.L$0 = SpillingKt.nullOutSpilledVariable(linkedHashMap);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new WebBrowserFragment$triggerResolvedDownload$2$result$1(this.$rawUrl, this.$headers, this.$ctx, linkedHashMap, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            QualityAndMasterStreamResolver.ResolutionResult resolutionResult = (QualityAndMasterStreamResolver.ResolutionResult) obj;
            if (StringsKt.startsWith(resolutionResult.getPlayUrl(), ProxyConfig.MATCH_HTTP, true)) {
                playUrl = resolutionResult.getPlayUrl();
            } else {
                playUrl = this.$rawUrl;
            }
            WebBrowserFragment.triggerResolvedDownload$dispatchDownload(WebBrowserFragment.this, this.$act, this.$ctx, this.$cleanTitle, this.$combinedSubtitles, this.$headers, this.$poster, playUrl);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void launchIframeDownload$default(WebBrowserFragment webBrowserFragment, String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        webBrowserFragment.launchIframeDownload(str, str2, map);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:29:0x0076  */
    public final void launchIframeDownload(String iframeUrl, String title, Map<String, String> headers) {
        String url;
        String title2 = title;
        Context context = getContext();
        if (context == null) {
            return;
        }
        if (this.isMouseModeActive) {
            toggleMouseMode$app_release(false);
        }
        stopAndPauseAllWebPlayback();
        OnBackPressedCallback onBackPressedCallback = this.browserBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(false);
        }
        for (BrowserTab browserTab : this.tabs) {
            browserTab.getGeckoView().setFocusable(false);
            browserTab.getGeckoView().setFocusableInTouchMode(false);
            browserTab.getGeckoView().clearFocus();
        }
        View view = getView();
        if (view != null) {
            view.clearFocus();
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null || (url = currentTab.getUrl()) == null) {
            url = "";
        } else {
            if (StringsKt.isBlank(url) || Intrinsics.areEqual(url, "about:blank")) {
                url = null;
            }
            if (url == null) {
                url = "";
            }
        }
        String str = url;
        WebWatchHistoryManager.Companion companion = WebWatchHistoryManager.INSTANCE;
        if (StringsKt.isBlank(title2) || Intrinsics.areEqual(title2, "Web Video")) {
            title2 = null;
        }
        if (title2 == null) {
            BrowserTab currentTab2 = getCurrentTab();
            title2 = currentTab2 != null ? currentTab2.getTitle() : null;
        }
        String strCleanWebTitle = companion.cleanWebTitle(title2);
        String str2 = StringsKt.isBlank(strCleanWebTitle) ? "Web Video" : strCleanWebTitle;
        BrowserTab currentTab3 = getCurrentTab();
        String posterUrl = currentTab3 != null ? currentTab3.getPosterUrl() : null;
        Toast.makeText(context, getString(R.string.ui_browser_download_resolving_format, str2), 0).show();
        getParentFragmentManager().beginTransaction().hide(this).add(R.id.main_content, PlayerFragment.INSTANCE.newInstanceForIframe(iframeUrl, str2, (8096 & 4) != 0 ? null : headers, (8096 & 8) != 0 ? 0L : 0L, (8096 & 16) != 0 ? null : posterUrl, (8096 & 32) != 0 ? null : null, (8096 & 64) != 0 ? null : str, (8096 & 128) != 0 ? null : null, (8096 & 256) != 0 ? null : null, (8096 & 512) != 0 ? null : null, (8096 & 1024) != 0 ? null : null, (8096 & 2048) != 0 ? null : null, (8096 & 4096) != 0 ? null : null, (8096 & 8192) != 0 ? null : "origin_web", (8096 & 16384) != 0 ? false : true, (8096 & 32768) != 0 ? null : str2)).addToBackStack("web_download_resolver").commitAllowingStateLoss();
        try {
            Result.Companion companion2 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            Result.m11376constructorimpl(Boolean.valueOf(getParentFragmentManager().executePendingTransactions()));
        } catch (Throwable th) {
            Result.Companion companion3 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final void observeBrowserDownloads() {
        if (this.layoutBrowserDownloadStrip == null) {
            return;
        }
        for (Map.Entry<String, VideoDownloadManager.DownloadStatus> entry : VideoDownloadManager.INSTANCE.getDownloadState().getValue().entrySet()) {
            String key = entry.getKey();
            if (entry.getValue() instanceof VideoDownloadManager.DownloadStatus.Completed) {
                this.dismissedDownloadBannerKeys.add("completed:" + key);
            }
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07432(null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2", f = "WebBrowserFragment.kt", i = {}, l = {4970}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07432 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C07432(Continuation<? super C07432> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07432(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07432) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        static final class AnonymousClass1<T> implements FlowCollector {
            final /* synthetic */ WebBrowserFragment this$0;

            AnonymousClass1(WebBrowserFragment webBrowserFragment) {
                this.this$0 = webBrowserFragment;
            }

            @Override // kotlinx.coroutines.flow.FlowCollector
            public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
                return emit((Map<String, ? extends VideoDownloadManager.DownloadStatus>) obj, (Continuation<? super Unit>) continuation);
            }

            public final Object emit(Map<String, ? extends VideoDownloadManager.DownloadStatus> map, Continuation<? super Unit> continuation) {
                View view;
                ImageButton imageButton;
                View view2;
                ImageButton imageButton2;
                ImageButton imageButton3;
                if (!this.this$0.isAdded() || this.this$0.getView() == null || this.this$0.layoutBrowserDownloadStrip == null) {
                    return Unit.INSTANCE;
                }
                WebBrowserFragment webBrowserFragment = this.this$0;
                for (Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus> entry : map.entrySet()) {
                    String key = entry.getKey();
                    VideoDownloadManager.DownloadStatus value = entry.getValue();
                    if ((value instanceof VideoDownloadManager.DownloadStatus.Connecting) || (value instanceof VideoDownloadManager.DownloadStatus.Downloading)) {
                        webBrowserFragment.dismissedDownloadBannerKeys.remove("completed:" + key);
                        webBrowserFragment.dismissedDownloadBannerKeys.remove("failed:" + key);
                    }
                }
                Set<Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus>> setEntrySet = map.entrySet();
                ArrayList arrayList = new ArrayList();
                for (T t : setEntrySet) {
                    if (((Map.Entry) t).getValue() instanceof VideoDownloadManager.DownloadStatus.Downloading) {
                        arrayList.add(t);
                    }
                }
                ArrayList arrayList2 = arrayList;
                Set<Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus>> setEntrySet2 = map.entrySet();
                ArrayList arrayList3 = new ArrayList();
                for (T t2 : setEntrySet2) {
                    if (((Map.Entry) t2).getValue() instanceof VideoDownloadManager.DownloadStatus.Connecting) {
                        arrayList3.add(t2);
                    }
                }
                ArrayList arrayList4 = arrayList3;
                Set<Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus>> setEntrySet3 = map.entrySet();
                WebBrowserFragment webBrowserFragment2 = this.this$0;
                T t3 = null;
                for (T t4 : setEntrySet3) {
                    Map.Entry entry2 = (Map.Entry) t4;
                    if (entry2.getValue() instanceof VideoDownloadManager.DownloadStatus.Completed) {
                        if (!webBrowserFragment2.dismissedDownloadBannerKeys.contains("completed:" + entry2.getKey())) {
                            t3 = t4;
                        }
                    }
                }
                final Map.Entry entry3 = (Map.Entry) t3;
                Set<Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus>> setEntrySet4 = map.entrySet();
                WebBrowserFragment webBrowserFragment3 = this.this$0;
                T t5 = null;
                for (T t6 : setEntrySet4) {
                    Map.Entry entry4 = (Map.Entry) t6;
                    if (entry4.getValue() instanceof VideoDownloadManager.DownloadStatus.Failed) {
                        if (!webBrowserFragment3.dismissedDownloadBannerKeys.contains("failed:" + entry4.getKey())) {
                            t5 = t6;
                        }
                    }
                }
                final Map.Entry entry5 = (Map.Entry) t5;
                Runnable runnable = this.this$0.downloadStripAutoHideRunnable;
                if (runnable != null) {
                    View view3 = this.this$0.layoutBrowserDownloadStrip;
                    if (view3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view3 = null;
                    }
                    Boxing.boxBoolean(view3.removeCallbacks(runnable));
                }
                this.this$0.downloadStripAutoHideRunnable = null;
                final Context context = this.this$0.getContext();
                if (context == null) {
                    return Unit.INSTANCE;
                }
                int iAccent = AppColors.INSTANCE.accent(context);
                if (!arrayList2.isEmpty()) {
                    Object value2 = ((Map.Entry) CollectionsKt.first((List) arrayList2)).getValue();
                    Intrinsics.checkNotNull(value2, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Downloading");
                    final VideoDownloadManager.DownloadStatus.Downloading downloading = (VideoDownloadManager.DownloadStatus.Downloading) value2;
                    int size = (arrayList2.size() + arrayList4.size()) - 1;
                    String str = size > 0 ? " (+" + size + ")" : "";
                    View view4 = this.this$0.layoutBrowserDownloadStrip;
                    if (view4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view4 = null;
                    }
                    view4.setVisibility(0);
                    ImageView imageView = this.this$0.ivBrowserDownloadIcon;
                    if (imageView == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView = null;
                    }
                    imageView.setImageResource(R.drawable.ic_file_download);
                    ImageView imageView2 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView2 = null;
                    }
                    imageView2.setImageTintList(ColorStateList.valueOf(iAccent));
                    TextView textView = this.this$0.tvBrowserDownloadTitle;
                    if (textView == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadTitle");
                        textView = null;
                    }
                    textView.setText(downloading.getTitle() + str);
                    String speedText = downloading.getSpeedText();
                    if (StringsKt.isBlank(speedText)) {
                        speedText = null;
                    }
                    String str2 = speedText != null ? " · " + speedText : null;
                    String str3 = str2 != null ? str2 : "";
                    TextView textView2 = this.this$0.tvBrowserDownloadStats;
                    if (textView2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView2 = null;
                    }
                    textView2.setText(this.this$0.getString(R.string.ui_browser_download_percent_format, Boxing.boxInt(downloading.getPercent())) + str3);
                    TextView textView3 = this.this$0.tvBrowserDownloadStats;
                    if (textView3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView3 = null;
                    }
                    textView3.setTextColor(iAccent);
                    TextView textView4 = this.this$0.btnBrowserDownloadAction;
                    if (textView4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                        textView4 = null;
                    }
                    textView4.setVisibility(8);
                    ProgressBar progressBar = this.this$0.pbBrowserDownload;
                    if (progressBar == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar = null;
                    }
                    progressBar.setVisibility(0);
                    ProgressBar progressBar2 = this.this$0.pbBrowserDownload;
                    if (progressBar2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar2 = null;
                    }
                    progressBar2.setIndeterminate(downloading.getPercent() <= 0);
                    ProgressBar progressBar3 = this.this$0.pbBrowserDownload;
                    if (progressBar3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar3 = null;
                    }
                    progressBar3.setProgress(RangesKt.coerceIn(downloading.getPercent(), 0, 100));
                    ProgressBar progressBar4 = this.this$0.pbBrowserDownload;
                    if (progressBar4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar4 = null;
                    }
                    progressBar4.setProgressTintList(ColorStateList.valueOf(iAccent));
                    final WebBrowserFragment webBrowserFragment4 = this.this$0;
                    final Function1 function1 = new Function1() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda4
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$8(webBrowserFragment4, (View) obj);
                        }
                    };
                    View view5 = this.this$0.layoutBrowserDownloadInfo;
                    if (view5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadInfo");
                        view5 = null;
                    }
                    view5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda7
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view6) {
                            function1.invoke(view6);
                        }
                    });
                    ImageButton imageButton4 = this.this$0.btnBrowserDownloadCancel;
                    if (imageButton4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadCancel");
                        imageButton3 = null;
                    } else {
                        imageButton3 = imageButton4;
                    }
                    final WebBrowserFragment webBrowserFragment5 = this.this$0;
                    imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view6) {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$10(context, webBrowserFragment5, downloading, view6);
                        }
                    });
                    Unit unit = Unit.INSTANCE;
                } else if (!arrayList4.isEmpty()) {
                    Object value3 = ((Map.Entry) CollectionsKt.first((List) arrayList4)).getValue();
                    Intrinsics.checkNotNull(value3, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Connecting");
                    final VideoDownloadManager.DownloadStatus.Connecting connecting = (VideoDownloadManager.DownloadStatus.Connecting) value3;
                    View view6 = this.this$0.layoutBrowserDownloadStrip;
                    if (view6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view6 = null;
                    }
                    view6.setVisibility(0);
                    ImageView imageView3 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView3 = null;
                    }
                    imageView3.setImageResource(R.drawable.ic_file_download);
                    ImageView imageView4 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView4 = null;
                    }
                    imageView4.setImageTintList(ColorStateList.valueOf(iAccent));
                    TextView textView5 = this.this$0.tvBrowserDownloadTitle;
                    if (textView5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadTitle");
                        textView5 = null;
                    }
                    textView5.setText(connecting.getTitle());
                    TextView textView6 = this.this$0.tvBrowserDownloadStats;
                    if (textView6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView6 = null;
                    }
                    textView6.setText(this.this$0.getString(R.string.ui_browser_download_connecting));
                    TextView textView7 = this.this$0.tvBrowserDownloadStats;
                    if (textView7 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView7 = null;
                    }
                    textView7.setTextColor(iAccent);
                    TextView textView8 = this.this$0.btnBrowserDownloadAction;
                    if (textView8 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                        textView8 = null;
                    }
                    textView8.setVisibility(8);
                    ProgressBar progressBar5 = this.this$0.pbBrowserDownload;
                    if (progressBar5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar5 = null;
                    }
                    progressBar5.setVisibility(0);
                    ProgressBar progressBar6 = this.this$0.pbBrowserDownload;
                    if (progressBar6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar6 = null;
                    }
                    progressBar6.setIndeterminate(true);
                    ProgressBar progressBar7 = this.this$0.pbBrowserDownload;
                    if (progressBar7 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar7 = null;
                    }
                    progressBar7.setIndeterminateTintList(ColorStateList.valueOf(iAccent));
                    View view7 = this.this$0.layoutBrowserDownloadInfo;
                    if (view7 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadInfo");
                        view7 = null;
                    }
                    final WebBrowserFragment webBrowserFragment6 = this.this$0;
                    view7.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda9
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view8) {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$11(webBrowserFragment6, view8);
                        }
                    });
                    ImageButton imageButton5 = this.this$0.btnBrowserDownloadCancel;
                    if (imageButton5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadCancel");
                        imageButton2 = null;
                    } else {
                        imageButton2 = imageButton5;
                    }
                    imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda10
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view8) {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$12(context, connecting, view8);
                        }
                    });
                    Unit unit2 = Unit.INSTANCE;
                } else if (entry3 != null) {
                    Object value4 = entry3.getValue();
                    Intrinsics.checkNotNull(value4, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Completed");
                    final VideoDownloadManager.DownloadStatus.Completed completed = (VideoDownloadManager.DownloadStatus.Completed) value4;
                    int color = Color.parseColor("#4ADE80");
                    View view8 = this.this$0.layoutBrowserDownloadStrip;
                    if (view8 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view8 = null;
                    }
                    view8.setVisibility(0);
                    ImageView imageView5 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView5 = null;
                    }
                    imageView5.setImageResource(R.drawable.ic_file_download);
                    ImageView imageView6 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView6 = null;
                    }
                    imageView6.setImageTintList(ColorStateList.valueOf(color));
                    TextView textView9 = this.this$0.tvBrowserDownloadTitle;
                    if (textView9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadTitle");
                        textView9 = null;
                    }
                    textView9.setText("✓ " + completed.getTitle());
                    TextView textView10 = this.this$0.tvBrowserDownloadStats;
                    if (textView10 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView10 = null;
                    }
                    textView10.setText(this.this$0.getString(R.string.ui_browser_download_completed));
                    TextView textView11 = this.this$0.tvBrowserDownloadStats;
                    if (textView11 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView11 = null;
                    }
                    textView11.setTextColor(color);
                    TextView textView12 = this.this$0.btnBrowserDownloadAction;
                    if (textView12 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                        textView12 = null;
                    }
                    textView12.setText(this.this$0.getString(R.string.ui_oynat));
                    TextView textView13 = this.this$0.btnBrowserDownloadAction;
                    if (textView13 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                        textView13 = null;
                    }
                    textView13.setVisibility(0);
                    ProgressBar progressBar8 = this.this$0.pbBrowserDownload;
                    if (progressBar8 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar8 = null;
                    }
                    progressBar8.setVisibility(8);
                    final WebBrowserFragment webBrowserFragment7 = this.this$0;
                    final Function1 function2 = new Function1() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$13(webBrowserFragment7, entry3, completed, (View) obj);
                        }
                    };
                    View view9 = this.this$0.layoutBrowserDownloadInfo;
                    if (view9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadInfo");
                        view9 = null;
                    }
                    view9.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda12
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view10) {
                            function2.invoke(view10);
                        }
                    });
                    TextView textView14 = this.this$0.btnBrowserDownloadAction;
                    if (textView14 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                        textView14 = null;
                    }
                    textView14.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda1
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view10) {
                            function2.invoke(view10);
                        }
                    });
                    ImageButton imageButton6 = this.this$0.btnBrowserDownloadCancel;
                    if (imageButton6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadCancel");
                        imageButton6 = null;
                    }
                    final WebBrowserFragment webBrowserFragment8 = this.this$0;
                    imageButton6.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda2
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view10) {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$16(webBrowserFragment8, entry3, view10);
                        }
                    });
                    final WebBrowserFragment webBrowserFragment9 = this.this$0;
                    Runnable runnable2 = new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda3
                        @Override // java.lang.Runnable
                        public final void run() {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$17(webBrowserFragment9, entry3);
                        }
                    };
                    this.this$0.downloadStripAutoHideRunnable = runnable2;
                    View view10 = this.this$0.layoutBrowserDownloadStrip;
                    if (view10 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view2 = null;
                    } else {
                        view2 = view10;
                    }
                    Boxing.boxBoolean(view2.postDelayed(runnable2, 10000L));
                } else if (entry5 == null) {
                    boolean zIsDownloadStripFocused = this.this$0.isDownloadStripFocused();
                    View view11 = this.this$0.layoutBrowserDownloadStrip;
                    if (view11 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view = null;
                    } else {
                        view = view11;
                    }
                    view.setVisibility(8);
                    if (zIsDownloadStripFocused) {
                        WebBrowserFragment webBrowserFragment10 = this.this$0;
                        webBrowserFragment10.requestSafeInitialTabFocus(webBrowserFragment10.getCurrentTab());
                    }
                    Unit unit3 = Unit.INSTANCE;
                } else {
                    Object value5 = entry5.getValue();
                    Intrinsics.checkNotNull(value5, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Failed");
                    final VideoDownloadManager.DownloadStatus.Failed failed = (VideoDownloadManager.DownloadStatus.Failed) value5;
                    int color2 = Color.parseColor("#FF6B6B");
                    View view12 = this.this$0.layoutBrowserDownloadStrip;
                    if (view12 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                        view12 = null;
                    }
                    view12.setVisibility(0);
                    ImageView imageView7 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView7 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView7 = null;
                    }
                    imageView7.setImageResource(R.drawable.ic_close);
                    ImageView imageView8 = this.this$0.ivBrowserDownloadIcon;
                    if (imageView8 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("ivBrowserDownloadIcon");
                        imageView8 = null;
                    }
                    imageView8.setImageTintList(ColorStateList.valueOf(color2));
                    TextView textView15 = this.this$0.tvBrowserDownloadTitle;
                    if (textView15 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadTitle");
                        textView15 = null;
                    }
                    textView15.setText(failed.getTitle());
                    TextView textView16 = this.this$0.tvBrowserDownloadStats;
                    if (textView16 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView16 = null;
                    }
                    textView16.setText(this.this$0.getString(R.string.ui_browser_download_failed));
                    TextView textView17 = this.this$0.tvBrowserDownloadStats;
                    if (textView17 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvBrowserDownloadStats");
                        textView17 = null;
                    }
                    textView17.setTextColor(color2);
                    TextView textView18 = this.this$0.btnBrowserDownloadAction;
                    if (textView18 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadAction");
                        textView18 = null;
                    }
                    textView18.setVisibility(8);
                    ProgressBar progressBar9 = this.this$0.pbBrowserDownload;
                    if (progressBar9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pbBrowserDownload");
                        progressBar9 = null;
                    }
                    progressBar9.setVisibility(8);
                    View view13 = this.this$0.layoutBrowserDownloadInfo;
                    if (view13 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadInfo");
                        view13 = null;
                    }
                    final WebBrowserFragment webBrowserFragment11 = this.this$0;
                    view13.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda5
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view14) {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$18(context, webBrowserFragment11, failed, view14);
                        }
                    });
                    ImageButton imageButton7 = this.this$0.btnBrowserDownloadCancel;
                    if (imageButton7 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBrowserDownloadCancel");
                        imageButton = null;
                    } else {
                        imageButton = imageButton7;
                    }
                    final WebBrowserFragment webBrowserFragment12 = this.this$0;
                    imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda6
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view14) {
                            WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$19(webBrowserFragment12, entry5, failed, view14);
                        }
                    });
                    Unit unit4 = Unit.INSTANCE;
                }
                return Unit.INSTANCE;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final Unit emit$lambda$8(WebBrowserFragment webBrowserFragment, View it) {
                Intrinsics.checkNotNullParameter(it, "it");
                FragmentActivity activity = webBrowserFragment.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null) {
                    MainActivityDrawerKt.openDrawerToDownloads(mainActivity);
                }
                return Unit.INSTANCE;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$10(final Context context, WebBrowserFragment webBrowserFragment, final VideoDownloadManager.DownloadStatus.Downloading downloading, View view) {
                new AlertDialog.Builder(context).setTitle(R.string.ui_browser_cancel_download).setMessage(webBrowserFragment.getString(R.string.ui_browser_cancel_download_confirm_format, downloading.getTitle())).setPositiveButton(R.string.ui_browser_cancel_action, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        WebBrowserFragment.C07432.AnonymousClass1.emit$lambda$10$0(context, downloading, dialogInterface, i);
                    }
                }).setNegativeButton(R.string.ui_browser_continue_action, (DialogInterface.OnClickListener) null).show();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$10$0(Context context, VideoDownloadManager.DownloadStatus.Downloading downloading, DialogInterface dialogInterface, int i) {
                VideoDownloadManager.INSTANCE.cancelDownload(context, downloading.getTitle());
                Toast.makeText(context, R.string.ui_browser_download_cancelled, 0).show();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$11(WebBrowserFragment webBrowserFragment, View view) {
                FragmentActivity activity = webBrowserFragment.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null) {
                    MainActivityDrawerKt.openDrawerToDownloads(mainActivity);
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$12(Context context, VideoDownloadManager.DownloadStatus.Connecting connecting, View view) {
                VideoDownloadManager.INSTANCE.cancelDownload(context, connecting.getTitle());
                Toast.makeText(context, R.string.ui_browser_download_cancelled, 0).show();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final Unit emit$lambda$13(WebBrowserFragment webBrowserFragment, Map.Entry entry, VideoDownloadManager.DownloadStatus.Completed completed, View it) {
                Intrinsics.checkNotNullParameter(it, "it");
                webBrowserFragment.dismissedDownloadBannerKeys.add("completed:" + entry.getKey());
                View view = webBrowserFragment.layoutBrowserDownloadStrip;
                if (view == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                    view = null;
                }
                view.setVisibility(8);
                webBrowserFragment.playCompletedDownloadFromBrowser(completed.getTitle(), completed.getFileUri());
                return Unit.INSTANCE;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$16(WebBrowserFragment webBrowserFragment, Map.Entry entry, View view) {
                boolean zIsDownloadStripFocused = webBrowserFragment.isDownloadStripFocused();
                webBrowserFragment.dismissedDownloadBannerKeys.add("completed:" + entry.getKey());
                View view2 = webBrowserFragment.layoutBrowserDownloadStrip;
                if (view2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                    view2 = null;
                }
                view2.setVisibility(8);
                if (zIsDownloadStripFocused) {
                    webBrowserFragment.requestSafeInitialTabFocus(webBrowserFragment.getCurrentTab());
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$17(WebBrowserFragment webBrowserFragment, Map.Entry entry) {
                webBrowserFragment.dismissedDownloadBannerKeys.add("completed:" + entry.getKey());
                if (!webBrowserFragment.isAdded() || webBrowserFragment.layoutBrowserDownloadStrip == null) {
                    return;
                }
                boolean zIsDownloadStripFocused = webBrowserFragment.isDownloadStripFocused();
                View view = webBrowserFragment.layoutBrowserDownloadStrip;
                if (view == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                    view = null;
                }
                view.setVisibility(8);
                if (zIsDownloadStripFocused) {
                    webBrowserFragment.requestSafeInitialTabFocus(webBrowserFragment.getCurrentTab());
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$18(Context context, WebBrowserFragment webBrowserFragment, VideoDownloadManager.DownloadStatus.Failed failed, View view) {
                int i = R.string.ui_browser_download_error_format;
                String error = failed.getError();
                if (error == null) {
                    error = "";
                }
                Toast.makeText(context, webBrowserFragment.getString(i, error), 1).show();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void emit$lambda$19(WebBrowserFragment webBrowserFragment, Map.Entry entry, VideoDownloadManager.DownloadStatus.Failed failed, View view) {
                boolean zIsDownloadStripFocused = webBrowserFragment.isDownloadStripFocused();
                webBrowserFragment.dismissedDownloadBannerKeys.add("failed:" + entry.getKey());
                VideoDownloadManager.INSTANCE.updateStatus(failed.getTitle(), VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
                View view2 = webBrowserFragment.layoutBrowserDownloadStrip;
                if (view2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                    view2 = null;
                }
                view2.setVisibility(8);
                if (zIsDownloadStripFocused) {
                    webBrowserFragment.requestSafeInitialTabFocus(webBrowserFragment.getCurrentTab());
                }
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (VideoDownloadManager.INSTANCE.getDownloadState().collect(new AnonymousClass1(WebBrowserFragment.this), this) == coroutine_suspended) {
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
    public final void playCompletedDownloadFromBrowser(String title, Uri fileUri) {
        MediaSourceType mediaSourceType;
        Context context = getContext();
        if (context == null) {
            return;
        }
        stopAndPauseAllWebPlayback();
        OnBackPressedCallback onBackPressedCallback = this.browserBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(false);
        }
        Uri uriFindLocalOfflineManifestUri = VideoDownloadManager.INSTANCE.findLocalOfflineManifestUri(context, title);
        Uri uri = uriFindLocalOfflineManifestUri == null ? fileUri : uriFindLocalOfflineManifestUri;
        if (uriFindLocalOfflineManifestUri != null) {
            mediaSourceType = MediaSourceType.HLS;
        } else {
            mediaSourceType = MediaSourceType.PROGRESSIVE;
        }
        MediaSourceType mediaSourceType2 = mediaSourceType;
        List<IframeVideoExtractor.ExtractedSubtitle> listFindDownloadedSubtitles = VideoDownloadManager.INSTANCE.findDownloadedSubtitles(context, title);
        PlayerFragment.Companion companion = PlayerFragment.INSTANCE;
        String string = uri.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        BrowserTab currentTab = getCurrentTab();
        getParentFragmentManager().beginTransaction().hide(this).add(R.id.main_content, companion.newInstanceForDirectMedia(string, title, (32468 & 4) != 0 ? null : null, (32468 & 8) != 0 ? CollectionsKt.emptyList() : listFindDownloadedSubtitles, (32468 & 16) != 0 ? 0L : 0L, (32468 & 32) != 0 ? null : currentTab != null ? currentTab.getPosterUrl() : null, (32468 & 64) != 0 ? null : null, (32468 & 128) != 0 ? null : null, (32468 & 256) != 0 ? null : mediaSourceType2, (32468 & 512) != 0 ? null : null, (32468 & 1024) != 0 ? null : null, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : null, (32468 & 16384) != 0 ? null : null, (32468 & 32768) != 0 ? null : "origin_web")).addToBackStack("web_downloaded_player").commitAllowingStateLoss();
        try {
            Result.Companion companion2 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            Result.m11376constructorimpl(Boolean.valueOf(getParentFragmentManager().executePendingTransactions()));
        } catch (Throwable th) {
            Result.Companion companion3 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelExtraction() {
        IframeVideoExtractor iframeVideoExtractor = this.activeExtractor;
        if (iframeVideoExtractor != null) {
            iframeVideoExtractor.release();
        }
        FrameLayout frameLayout = null;
        this.activeExtractor = null;
        this.isPlayerTriggerInProgress = false;
        FrameLayout frameLayout2 = this.layoutExtractingOverlay;
        if (frameLayout2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
        } else {
            frameLayout = frameLayout2;
        }
        frameLayout.setVisibility(8);
    }

    private final void pauseAllWebMediaKeepTabsActive() {
        Unit unit;
        GhostGeckoRuntimeManager.INSTANCE.pauseAllWebMedia();
        for (BrowserTab browserTab : this.tabs) {
            try {
                Result.Companion companion = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment = this;
                MediaSession activeMediaSession = browserTab.getActiveMediaSession();
                if (activeMediaSession != null) {
                    activeMediaSession.pause();
                }
                MediaSession activeMediaSession2 = browserTab.getActiveMediaSession();
                if (activeMediaSession2 != null) {
                    activeMediaSession2.muteAudio(true);
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    private final void stopAndPauseAllWebPlayback() {
        Unit unit;
        GhostGeckoRuntimeManager.INSTANCE.pauseAllWebMedia();
        for (BrowserTab browserTab : this.tabs) {
            try {
                Result.Companion companion = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment = this;
                MediaSession activeMediaSession = browserTab.getActiveMediaSession();
                if (activeMediaSession != null) {
                    activeMediaSession.pause();
                }
                MediaSession activeMediaSession2 = browserTab.getActiveMediaSession();
                if (activeMediaSession2 != null) {
                    activeMediaSession2.muteAudio(true);
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            try {
                Result.Companion companion3 = Result.INSTANCE;
                WebBrowserFragment webBrowserFragment2 = this;
                browserTab.getSession().setActive(false);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isHlsUrl(String url) {
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/hls/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "virtual_master", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidvid_resolved", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pilavyer_resolved", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pornhub_scan", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/sheila/", false, 2, (Object) null)) {
            return true;
        }
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null)) {
            return StringsKt.contains$default((CharSequence) str, (CharSequence) "ciner.com.tr", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/vodhls/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "index-", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null);
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void launchResolvedPlayer$default(WebBrowserFragment webBrowserFragment, String str, String str2, Map map, List list, int i, Object obj) {
        if ((i & 8) != 0) {
            list = CollectionsKt.emptyList();
        }
        webBrowserFragment.launchResolvedPlayer(str, str2, map, list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void launchResolvedPlayer(String rawUrl, String pageTitle, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
        Object objM11376constructorimpl;
        stopAndPauseAllWebPlayback();
        if (this.isMouseModeActive) {
            toggleMouseMode$app_release(false);
        }
        String lowerCase = rawUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        TextView textView = null;
        FrameLayout frameLayout = null;
        TextView textView2 = null;
        FrameLayout frameLayout2 = null;
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        LifecycleCoroutineScope lifecycleScope = (LifecycleCoroutineScope) objM11376constructorimpl;
        if (lifecycleScope == null) {
            lifecycleScope = LifecycleOwnerKt.getLifecycleScope(this);
        }
        if (isHlsUrl(rawUrl)) {
            FrameLayout frameLayout3 = this.layoutExtractingOverlay;
            if (frameLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout = frameLayout3;
            }
            frameLayout.setVisibility(8);
            this.isPlayerTriggerInProgress = false;
            launchNativePlayer(rawUrl, pageTitle, headers, subtitles, MediaSourceType.HLS);
            return;
        }
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".webm", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".mkv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dt-switch.akamaized.net", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dt-vod-beinsports", false, 2, (Object) null)) {
            FrameLayout frameLayout4 = this.layoutExtractingOverlay;
            if (frameLayout4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
                frameLayout4 = null;
            }
            frameLayout4.setVisibility(0);
            TextView textView3 = this.tvExtractingSubtitle;
            if (textView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvExtractingSubtitle");
            } else {
                textView = textView3;
            }
            textView.setText(getString(R.string.ui_browser_detecting_master_stream));
            BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getMain(), null, new C07401(pageTitle, headers, subtitles, lowerCase, rawUrl, null), 2, null);
            return;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "virtual_master", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidvid_resolved", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pilavyer_resolved", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pornhub_scan", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/sheila/", false, 2, (Object) null) || ((StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null)) || (StringsKt.contains$default((CharSequence) str, (CharSequence) "ciner.com.tr", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/vodhls/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "index-", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null)))) {
            FrameLayout frameLayout5 = this.layoutExtractingOverlay;
            if (frameLayout5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout2 = frameLayout5;
            }
            frameLayout2.setVisibility(8);
            this.isPlayerTriggerInProgress = false;
            launchNativePlayer(rawUrl, pageTitle, headers, subtitles, MediaSourceType.HLS);
            return;
        }
        FrameLayout frameLayout6 = this.layoutExtractingOverlay;
        if (frameLayout6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            frameLayout6 = null;
        }
        frameLayout6.setVisibility(0);
        TextView textView4 = this.tvExtractingSubtitle;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvExtractingSubtitle");
        } else {
            textView2 = textView4;
        }
        textView2.setText(getString(R.string.ui_browser_detecting_master_stream));
        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, Dispatchers.getMain(), null, new C07412(pageTitle, headers, subtitles, rawUrl, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$1", f = "WebBrowserFragment.kt", i = {}, l = {5242}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07401 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $lower;
        final /* synthetic */ String $pageTitle;
        final /* synthetic */ String $rawUrl;
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07401(String str, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> list, String str2, String str3, Continuation<? super C07401> continuation) {
            super(2, continuation);
            this.$pageTitle = str;
            this.$headers = map;
            this.$subtitles = list;
            this.$lower = str2;
            this.$rawUrl = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07401(this.$pageTitle, this.$headers, this.$subtitles, this.$lower, this.$rawUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07401) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            FrameLayout frameLayout = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new WebBrowserFragment$launchResolvedPlayer$1$finalUrl$1(this.$lower, this.$rawUrl, this.$headers, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            String str = (String) obj;
            FrameLayout frameLayout2 = WebBrowserFragment.this.layoutExtractingOverlay;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout = frameLayout2;
            }
            frameLayout.setVisibility(8);
            WebBrowserFragment.this.isPlayerTriggerInProgress = false;
            Log.d(WebBrowserFragment.this.TAG, "🚀 MP4/Akamai doğrudan akış başlatılıyor: " + StringsKt.take(str, 150));
            WebBrowserFragment.this.launchNativePlayer(str, this.$pageTitle, this.$headers, this.$subtitles, MediaSourceType.PROGRESSIVE);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$2", f = "WebBrowserFragment.kt", i = {0}, l = {5291}, m = "invokeSuspend", n = {"knownQualities"}, s = {"L$0"}, v = 1)
    static final class C07412 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $pageTitle;
        final /* synthetic */ String $rawUrl;
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07412(String str, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> list, String str2, Continuation<? super C07412> continuation) {
            super(2, continuation);
            this.$pageTitle = str;
            this.$headers = map;
            this.$subtitles = list;
            this.$rawUrl = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WebBrowserFragment.this.new C07412(this.$pageTitle, this.$headers, this.$subtitles, this.$rawUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07412) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MediaSourceType mediaSourceType;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            FrameLayout frameLayout = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                CopyOnWriteArrayList sniffedVideoUrls = WebBrowserFragment.this.getSniffedVideoUrls();
                ArrayList<SniffedMedia> arrayList = new ArrayList();
                for (Object obj2 : sniffedVideoUrls) {
                    if (!((SniffedMedia) obj2).isAdOrPreview()) {
                        arrayList.add(obj2);
                    }
                }
                for (SniffedMedia sniffedMedia : arrayList) {
                    String lowerCase = (sniffedMedia.getResolution() + " " + sniffedMedia.getUrl()).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String str = lowerCase;
                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) "1080", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("1080p", sniffedMedia.getUrl());
                    } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "720", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("720p", sniffedMedia.getUrl());
                    } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "480", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("480p", sniffedMedia.getUrl());
                    } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "360", false, 2, (Object) null)) {
                        linkedHashMap.putIfAbsent("360p", sniffedMedia.getUrl());
                    }
                }
                this.L$0 = SpillingKt.nullOutSpilledVariable(linkedHashMap);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new WebBrowserFragment$launchResolvedPlayer$2$result$1(this.$rawUrl, this.$headers, WebBrowserFragment.this, linkedHashMap, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            QualityAndMasterStreamResolver.ResolutionResult resolutionResult = (QualityAndMasterStreamResolver.ResolutionResult) obj;
            FrameLayout frameLayout2 = WebBrowserFragment.this.layoutExtractingOverlay;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout = frameLayout2;
            }
            frameLayout.setVisibility(8);
            WebBrowserFragment.this.isPlayerTriggerInProgress = false;
            if (StringsKt.contains((CharSequence) resolutionResult.getPlayUrl(), (CharSequence) ".mpd", true)) {
                mediaSourceType = MediaSourceType.DASH;
            } else if (WebBrowserFragment.this.isHlsUrl(resolutionResult.getPlayUrl())) {
                mediaSourceType = MediaSourceType.HLS;
            } else if (StringsKt.contains((CharSequence) resolutionResult.getPlayUrl(), (CharSequence) ".mp4", true) || StringsKt.contains((CharSequence) resolutionResult.getPlayUrl(), (CharSequence) ".webm", true) || StringsKt.contains((CharSequence) resolutionResult.getPlayUrl(), (CharSequence) ".mkv", true)) {
                mediaSourceType = MediaSourceType.PROGRESSIVE;
            } else {
                mediaSourceType = MediaSourceType.HLS;
            }
            MediaSourceType mediaSourceType2 = mediaSourceType;
            Log.d(WebBrowserFragment.this.TAG, "🚀 Çözümlenen en iyi akış başlatılıyor (" + resolutionResult.getDetectedQualities() + ", format=" + mediaSourceType2 + "): " + StringsKt.take(resolutionResult.getPlayUrl(), 150));
            WebBrowserFragment.this.launchNativePlayer(resolutionResult.getPlayUrl(), this.$pageTitle, this.$headers, this.$subtitles, mediaSourceType2);
            return Unit.INSTANCE;
        }
    }

    static /* synthetic */ void handleMHubPlayInterception$default(WebBrowserFragment webBrowserFragment, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        webBrowserFragment.handleMHubPlayInterception(str, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleMHubPlayInterception(String playUrl, String pageTitle) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        Toast.makeText(context, R.string.ui_browser_mhub_resolving, 0).show();
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07381(playUrl, this, pageTitle, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1", f = "WebBrowserFragment.kt", i = {1}, l = {5317, 5318}, m = "invokeSuspend", n = {"res"}, s = {"L$0"}, v = 1)
    static final class C07381 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $pageTitle;
        final /* synthetic */ String $playUrl;
        Object L$0;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07381(String str, WebBrowserFragment webBrowserFragment, String str2, Continuation<? super C07381> continuation) {
            super(2, continuation);
            this.$playUrl = str;
            this.this$0 = webBrowserFragment;
            this.$pageTitle = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07381(this.$playUrl, this.this$0, this.$pageTitle, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07381) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x005c, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WebBrowserFragment.C07381.C01861(r9.this$0, r10, r9.$pageTitle, null), r9) == r0) goto L15;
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
                com.gunes.tv.MHubEngine$MHubResolveResult r0 = (com.gunes.tv.MHubEngine.MHubResolveResult) r0
                kotlin.ResultKt.throwOnFailure(r10)
                goto L5f
            L16:
                java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r10.<init>(r0)
                throw r10
            L1e:
                kotlin.ResultKt.throwOnFailure(r10)
                goto L39
            L22:
                kotlin.ResultKt.throwOnFailure(r10)
                r10 = r3
                com.gunes.tv.MHubEngine r3 = com.gunes.tv.MHubEngine.INSTANCE
                java.lang.String r4 = r9.$playUrl
                r6 = r9
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r9.label = r10
                r5 = 0
                r7 = 2
                r8 = 0
                java.lang.Object r10 = com.gunes.tv.MHubEngine.resolveStream$default(r3, r4, r5, r6, r7, r8)
                if (r10 != r0) goto L39
                goto L5e
            L39:
                com.gunes.tv.MHubEngine$MHubResolveResult r10 = (com.gunes.tv.MHubEngine.MHubResolveResult) r10
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1$1 r3 = new com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1$1
                com.gunes.tv.WebBrowserFragment r4 = r9.this$0
                java.lang.String r5 = r9.$pageTitle
                r6 = 0
                r3.<init>(r4, r10, r5, r6)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r4 = r9
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                java.lang.Object r10 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r10)
                r9.L$0 = r10
                r9.label = r2
                java.lang.Object r10 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
                if (r10 != r0) goto L5f
            L5e:
                return r0
            L5f:
                kotlin.Unit r10 = kotlin.Unit.INSTANCE
                return r10
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment.C07381.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01861 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $pageTitle;
            final /* synthetic */ MHubEngine.MHubResolveResult $res;
            int label;
            final /* synthetic */ WebBrowserFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01861(WebBrowserFragment webBrowserFragment, MHubEngine.MHubResolveResult mHubResolveResult, String str, Continuation<? super C01861> continuation) {
                super(2, continuation);
                this.this$0 = webBrowserFragment;
                this.$res = mHubResolveResult;
                this.$pageTitle = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01861(this.this$0, this.$res, this.$pageTitle, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01861) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.this$0.isAdded()) {
                    return Unit.INSTANCE;
                }
                MHubEngine.MHubResolveResult mHubResolveResult = this.$res;
                if (mHubResolveResult != null && !StringsKt.isBlank(mHubResolveResult.getUrl())) {
                    String name = this.$res.getName();
                    String str = this.$pageTitle;
                    WebBrowserFragment webBrowserFragment = this.this$0;
                    if (StringsKt.isBlank(name)) {
                        if (str == null) {
                            BrowserTab currentTab = webBrowserFragment.getCurrentTab();
                            name = currentTab != null ? currentTab.getTitle() : null;
                            if (name == null) {
                                name = webBrowserFragment.getString(R.string.ui_browser_mhub_live_default);
                                Intrinsics.checkNotNullExpressionValue(name, "getString(...)");
                            }
                        } else {
                            name = str;
                        }
                    }
                    WebBrowserFragment.launchNativePlayer$default(this.this$0, this.$res.getUrl(), name, this.$res.getHeaders(), null, MediaSourceType.HLS, 8, null);
                } else {
                    Toast.makeText(this.this$0.getContext(), R.string.ui_browser_mhub_resolve_failed, 1).show();
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showMHubAddDialog(final MHubEngine.MHubAddonManifest manifest) {
        Object objM11376constructorimpl;
        final Context context = getContext();
        if (context == null) {
            return;
        }
        FragmentActivity activity = getActivity();
        final MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            String host = new URI(manifest.getBaseUrl()).getHost();
            if (host == null) {
                host = "";
            }
            objM11376constructorimpl = Result.m11376constructorimpl(host);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String baseUrl = manifest.getBaseUrl();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = baseUrl;
        }
        final String str = (String) objM11376constructorimpl;
        String str2 = str;
        if (StringsKt.isBlank(str2)) {
            return;
        }
        ConcurrentHashMap.KeySetView<String, Boolean> keySetView = promptedMHubDomains;
        String lowerCase = str.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (keySetView.contains(lowerCase)) {
            return;
        }
        List<Provider> providers = mainActivity.getProviders();
        if (!(providers instanceof Collection) || !providers.isEmpty()) {
            for (Provider provider : providers) {
                if ((provider instanceof Provider.MediaHub) && StringsKt.contains((CharSequence) ((Provider.MediaHub) provider).getMediaHubProvider().getServerUrl(), (CharSequence) str2, true)) {
                    return;
                }
            }
        }
        ConcurrentHashMap.KeySetView<String, Boolean> keySetView2 = promptedMHubDomains;
        String lowerCase2 = str.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        keySetView2.add(lowerCase2);
        new AlertDialog.Builder(context).setTitle(R.string.ui_browser_mhub_detected_title).setMessage(getString(R.string.ui_browser_mhub_detected_msg_format, manifest.getName())).setPositiveButton(R.string.ui_browser_mhub_add_to_list, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda52
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WebBrowserFragment.showMHubAddDialog$lambda$2(manifest, mainActivity, context, this, str, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_close, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showMHubAddDialog$lambda$2(MHubEngine.MHubAddonManifest mHubAddonManifest, MainActivity mainActivity, Context context, WebBrowserFragment webBrowserFragment, String str, DialogInterface dialogInterface, int i) {
        String name = mHubAddonManifest.getName();
        if (StringsKt.isBlank(name)) {
            name = str;
        }
        String str2 = name;
        String baseUrl = mHubAddonManifest.getBaseUrl();
        String icon = mHubAddonManifest.getIcon();
        if (StringsKt.isBlank(icon)) {
            icon = null;
        }
        mainActivity.getProviders().add(new Provider.MediaHub(new MediaHubProvider(str2, baseUrl, "channels", null, null, null, null, icon, null, 376, null), "TV"));
        MainActivityProviderRepoKt.saveProviders(mainActivity);
        Toast.makeText(context, webBrowserFragment.getString(R.string.ui_browser_mhub_added_format, mHubAddonManifest.getName()), 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String buildMHubErrorPageHtml(String siteUrl) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            String host = new URI(siteUrl).getHost();
            if (host == null) {
                host = "";
            }
            objM11376constructorimpl = Result.m11376constructorimpl(host);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = siteUrl;
        }
        String upperCase = ((String) objM11376constructorimpl).toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        String strHtmlEncode = TextUtils.htmlEncode(upperCase);
        String strHtmlEncode2 = TextUtils.htmlEncode(getString(R.string.ui_browser_mhub_page_title_format, upperCase));
        String strHtmlEncode3 = TextUtils.htmlEncode(getString(R.string.ui_browser_mhub_page_badge));
        String strHtmlEncode4 = TextUtils.htmlEncode(getString(R.string.ui_browser_mhub_page_desc));
        String strHtmlEncode5 = TextUtils.htmlEncode(getString(R.string.ui_browser_mhub_page_btn));
        String strHtmlEncode6 = TextUtils.htmlEncode(getString(R.string.ui_browser_mhub_page_note));
        return StringsKt.trimIndent("\n            <!DOCTYPE html>\n            <html>\n            <head>\n            <meta charset=\"utf-8\">\n            <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n            <title>" + strHtmlEncode2 + "</title>\n            <style>\n              body { background: #14171c; color: #fff; font-family: -apple-system, BlinkMacSystemFont, \"Segoe UI\", Roboto, sans-serif; display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: 100vh; margin: 0; text-align: center; padding: 24px; box-sizing: border-box; }\n              .card { background: #1c222b; border-radius: 20px; padding: 36px 28px; max-width: 460px; box-shadow: 0 12px 40px rgba(0,0,0,0.5); border: 1px solid rgba(255,255,255,0.08); }\n              .badge { background: #eb2b58; color: #fff; padding: 6px 14px; border-radius: 20px; font-weight: bold; font-size: 13px; display: inline-block; margin-bottom: 16px; letter-spacing: 0.5px; }\n              h1 { font-size: 24px; margin: 0 0 12px; font-weight: 700; color: #f4f6f8; }\n              p { font-size: 14px; color: #9aa1b0; line-height: 1.6; margin: 0 0 28px; }\n              .btn { background: #e50914; color: #fff; border: none; padding: 15px 32px; border-radius: 12px; font-size: 16px; font-weight: bold; cursor: pointer; text-decoration: none; display: inline-block; box-shadow: 0 4px 16px rgba(229,9,20,0.4); }\n              .note { margin-top: 24px; font-size: 12px; color: #5a6272; }\n            </style>\n            </head>\n            <body>\n              <div class=\"card\">\n                <div class=\"badge\">" + strHtmlEncode3 + "</div>\n                <h1>" + strHtmlEncode + "</h1>\n                <p>" + strHtmlEncode4 + "</p>\n                <a href=\"gunestv://action/add_mhub?url=" + Uri.encode(siteUrl) + "&name=" + Uri.encode(upperCase) + "\" class=\"btn\">" + strHtmlEncode5 + "</a>\n                <div class=\"note\">" + strHtmlEncode6 + "</div>\n              </div>\n            </body>\n            </html>\n        ");
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void launchNativePlayer$default(WebBrowserFragment webBrowserFragment, String str, String str2, Map map, List list, MediaSourceType mediaSourceType, int i, Object obj) {
        if ((i & 8) != 0) {
            list = CollectionsKt.emptyList();
        }
        List list2 = list;
        if ((i & 16) != 0) {
            mediaSourceType = null;
        }
        webBrowserFragment.launchNativePlayer(str, str2, map, list2, mediaSourceType);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:32:0x00ac  */
    public final void launchNativePlayer(String videoUrl, String title, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, MediaSourceType detectedFormat) {
        String url;
        String str;
        ArrayList arrayList;
        String str2;
        WebWatchItem webWatchItemRecordPlayback;
        MediaSourceType mediaSourceType;
        String str3;
        String detectedPlayerIframeUrl;
        String str4;
        String str5;
        String str6;
        String title2 = title;
        if (this.isMouseModeActive) {
            toggleMouseMode$app_release(false);
        }
        stopAndPauseAllWebPlayback();
        OnBackPressedCallback onBackPressedCallback = this.browserBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(false);
        }
        for (BrowserTab browserTab : this.tabs) {
            browserTab.getGeckoView().setFocusable(false);
            browserTab.getGeckoView().setFocusableInTouchMode(false);
            browserTab.getGeckoView().clearFocus();
        }
        View view = getView();
        if (view != null) {
            view.clearFocus();
        }
        List listPlus = CollectionsKt.plus((Collection) subtitles, (Iterable) getSniffedSubtitles());
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : listPlus) {
            if (hashSet.add(((IframeVideoExtractor.ExtractedSubtitle) obj).getUrl())) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = arrayList2;
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null || (url = currentTab.getUrl()) == null) {
            url = "";
        } else {
            if (StringsKt.isBlank(url) || Intrinsics.areEqual(url, "about:blank")) {
                url = null;
            }
            if (url == null) {
                url = "";
            }
        }
        WebWatchHistoryManager.Companion companion = WebWatchHistoryManager.INSTANCE;
        if (StringsKt.isBlank(title2) || Intrinsics.areEqual(title2, "Web Video")) {
            title2 = null;
        }
        if (title2 == null) {
            BrowserTab currentTab2 = getCurrentTab();
            title2 = currentTab2 != null ? currentTab2.getTitle() : null;
        }
        String strCleanWebTitle = companion.cleanWebTitle(title2);
        BrowserTab currentTab3 = getCurrentTab();
        String posterUrl = currentTab3 != null ? currentTab3.getPosterUrl() : null;
        String str7 = "origin_vod";
        boolean z = Intrinsics.areEqual(this.browserOrigin, "origin_vod") || this.isAutoDispatchMode || !(((str6 = this.autoDispatchVodStreamId) == null || StringsKt.isBlank(str6)) && this.autoDispatchVodSourceId == -1);
        boolean zAreEqual = Intrinsics.areEqual(this.browserOrigin, "origin_live");
        if (this.isIncognitoMode || getContext() == null || z || zAreEqual) {
            str = url;
            arrayList = arrayList3;
            str2 = posterUrl;
            webWatchItemRecordPlayback = null;
        } else {
            WebWatchHistoryManager.Companion companion2 = WebWatchHistoryManager.INSTANCE;
            Context contextRequireContext = requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            WebWatchHistoryManager companion3 = companion2.getInstance(contextRequireContext);
            str = url;
            arrayList = arrayList3;
            str2 = posterUrl;
            webWatchItemRecordPlayback = companion3.recordPlayback(str, videoUrl, strCleanWebTitle, str2, "direct", headers, arrayList);
        }
        if (detectedFormat != null && detectedFormat != MediaSourceType.UNKNOWN) {
            mediaSourceType = (detectedFormat == MediaSourceType.PROGRESSIVE && isHlsUrl(videoUrl)) ? MediaSourceType.HLS : detectedFormat;
        } else {
            String str8 = videoUrl;
            if (StringsKt.contains((CharSequence) str8, (CharSequence) ".mpd", true)) {
                mediaSourceType = MediaSourceType.DASH;
            } else if (isHlsUrl(videoUrl)) {
                mediaSourceType = MediaSourceType.HLS;
            } else if (StringsKt.contains((CharSequence) str8, (CharSequence) ".mp4", true) || StringsKt.contains((CharSequence) str8, (CharSequence) ".mkv", true) || StringsKt.contains((CharSequence) str8, (CharSequence) ".webm", true) || StringsKt.contains((CharSequence) str8, (CharSequence) "dt-switch", true) || StringsKt.contains((CharSequence) str8, (CharSequence) "akamaized", true)) {
                mediaSourceType = MediaSourceType.PROGRESSIVE;
            } else {
                mediaSourceType = MediaSourceType.HLS;
            }
        }
        if (z && (str5 = this.autoDispatchMovieTitle) != null && !StringsKt.isBlank(str5)) {
            strCleanWebTitle = this.autoDispatchMovieTitle;
            Intrinsics.checkNotNull(strCleanWebTitle);
        }
        if (z && (str4 = this.autoDispatchPosterUrl) != null && !StringsKt.isBlank(str4)) {
            str2 = this.autoDispatchPosterUrl;
        }
        long j = z ? this.autoDispatchStartPositionMs : 0L;
        if (z) {
            str3 = str7;
        } else if (zAreEqual) {
            str3 = "origin_live";
        } else {
            str7 = "origin_web";
            str3 = str7;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<String, String> entry : headers.entrySet()) {
            if (!StringsKt.equals(entry.getKey(), HttpHeaders.ACCEPT_ENCODING, true)) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        Map<String, String> mutableMap = MapsKt.toMutableMap(linkedHashMap);
        BrowserTab currentTab4 = getCurrentTab();
        if (currentTab4 != null && (detectedPlayerIframeUrl = currentTab4.getDetectedPlayerIframeUrl()) != null) {
            if (StringsKt.isBlank(detectedPlayerIframeUrl)) {
                detectedPlayerIframeUrl = null;
            }
            if (detectedPlayerIframeUrl != null) {
                mutableMap.put("IframeUrl", detectedPlayerIframeUrl);
            }
        }
        if (!StringsKt.isBlank(str)) {
            mutableMap.put("WebPageUrl", str);
        }
        WebWatchItem webWatchItem = webWatchItemRecordPlayback;
        PlayerFragment.Companion companion4 = PlayerFragment.INSTANCE;
        String id = (z || zAreEqual || webWatchItem == null) ? null : webWatchItem.getId();
        String str9 = this.autoDispatchTmdbId;
        String str10 = this.autoDispatchImdbId;
        Integer num = this.autoDispatchSeason;
        Integer num2 = this.autoDispatchEpisode;
        Integer numValueOf = Integer.valueOf(this.autoDispatchVodSourceId);
        Integer num3 = numValueOf.intValue() != -1 ? numValueOf : null;
        ArrayList arrayList4 = arrayList;
        MediaSourceType mediaSourceType2 = mediaSourceType;
        PlayerFragment playerFragmentNewInstanceForDirectMedia = companion4.newInstanceForDirectMedia(videoUrl, strCleanWebTitle, mutableMap, arrayList4, j, str2, id, str, mediaSourceType2, str9, str10, num, num2, num3, this.autoDispatchVodStreamId, str3);
        if (this.isAutoDispatchMode) {
            Log.d(this.TAG, "🔄 [AutoDispatch] Akış PlayerFragment'a devrediliyor: " + StringsKt.take(videoUrl, 150));
            stopAndPauseAllWebPlayback();
            Function4<? super String, ? super Map<String, String>, ? super List<IframeVideoExtractor.ExtractedSubtitle>, ? super MediaSourceType, Unit> function4 = this.onAutoDispatchStreamResolved;
            this.onAutoDispatchStreamResolved = null;
            if (function4 != null) {
                function4.invoke(videoUrl, mutableMap, arrayList4, mediaSourceType2);
                return;
            }
            return;
        }
        FragmentTransaction fragmentTransactionAddToBackStack = getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, playerFragmentNewInstanceForDirectMedia).addToBackStack("web_player");
        Intrinsics.checkNotNullExpressionValue(fragmentTransactionAddToBackStack, "addToBackStack(...)");
        fragmentTransactionAddToBackStack.commitAllowingStateLoss();
        try {
            Result.Companion companion5 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            Result.m11376constructorimpl(Boolean.valueOf(getParentFragmentManager().executePendingTransactions()));
        } catch (Throwable th) {
            Result.Companion companion6 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void launchIframePlayer$default(WebBrowserFragment webBrowserFragment, String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        webBrowserFragment.launchIframePlayer(str, str2, map);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:26:0x006f  */
    public final void launchIframePlayer(String iframeUrl, String title, Map<String, String> headers) {
        String url;
        WebWatchItem webWatchItemRecordPlayback;
        String str;
        String str2;
        String str3;
        String str4;
        String title2 = title;
        if (this.isMouseModeActive) {
            toggleMouseMode$app_release(false);
        }
        stopAndPauseAllWebPlayback();
        OnBackPressedCallback onBackPressedCallback = this.browserBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(false);
        }
        for (BrowserTab browserTab : this.tabs) {
            browserTab.getGeckoView().setFocusable(false);
            browserTab.getGeckoView().setFocusableInTouchMode(false);
            browserTab.getGeckoView().clearFocus();
        }
        View view = getView();
        if (view != null) {
            view.clearFocus();
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab == null || (url = currentTab.getUrl()) == null) {
            url = "";
        } else {
            if (StringsKt.isBlank(url) || Intrinsics.areEqual(url, "about:blank")) {
                url = null;
            }
            if (url == null) {
                url = "";
            }
        }
        String str5 = url;
        WebWatchHistoryManager.Companion companion = WebWatchHistoryManager.INSTANCE;
        if (StringsKt.isBlank(title2) || Intrinsics.areEqual(title2, "Web Video")) {
            title2 = null;
        }
        if (title2 == null) {
            BrowserTab currentTab2 = getCurrentTab();
            title2 = currentTab2 != null ? currentTab2.getTitle() : null;
        }
        String strCleanWebTitle = companion.cleanWebTitle(title2);
        BrowserTab currentTab3 = getCurrentTab();
        String posterUrl = currentTab3 != null ? currentTab3.getPosterUrl() : null;
        String str6 = "origin_vod";
        boolean z = Intrinsics.areEqual(this.browserOrigin, "origin_vod") || this.isAutoDispatchMode || !(((str4 = this.autoDispatchVodStreamId) == null || StringsKt.isBlank(str4)) && this.autoDispatchVodSourceId == -1);
        boolean zAreEqual = Intrinsics.areEqual(this.browserOrigin, "origin_live");
        if (this.isIncognitoMode || getContext() == null || z || zAreEqual) {
            webWatchItemRecordPlayback = null;
        } else {
            WebWatchHistoryManager.Companion companion2 = WebWatchHistoryManager.INSTANCE;
            Context contextRequireContext = requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            webWatchItemRecordPlayback = companion2.getInstance(contextRequireContext).recordPlayback(str5, iframeUrl, strCleanWebTitle, posterUrl, "iframe", headers, CollectionsKt.emptyList());
        }
        if (z && (str3 = this.autoDispatchMovieTitle) != null && !StringsKt.isBlank(str3)) {
            strCleanWebTitle = this.autoDispatchMovieTitle;
            Intrinsics.checkNotNull(strCleanWebTitle);
        }
        String str7 = strCleanWebTitle;
        if (z && (str2 = this.autoDispatchPosterUrl) != null && !StringsKt.isBlank(str2)) {
            posterUrl = this.autoDispatchPosterUrl;
        }
        String str8 = posterUrl;
        long j = z ? this.autoDispatchStartPositionMs : 0L;
        if (z) {
            str = str6;
        } else if (zAreEqual) {
            str = "origin_live";
        } else {
            str6 = "origin_web";
            str = str6;
        }
        PlayerFragment.Companion companion3 = PlayerFragment.INSTANCE;
        String id = (z || zAreEqual || webWatchItemRecordPlayback == 0) ? null : webWatchItemRecordPlayback.getId();
        String str9 = this.autoDispatchTmdbId;
        String str10 = this.autoDispatchImdbId;
        Integer num = this.autoDispatchSeason;
        Integer num2 = this.autoDispatchEpisode;
        Integer numValueOf = Integer.valueOf(this.autoDispatchVodSourceId);
        getParentFragmentManager().beginTransaction().hide(this).add(R.id.main_content, companion3.newInstanceForIframe(iframeUrl, str7, (8096 & 4) != 0 ? null : headers, (8096 & 8) != 0 ? 0L : j, (8096 & 16) != 0 ? null : str8, (8096 & 32) != 0 ? null : id, (8096 & 64) != 0 ? null : str5, (8096 & 128) != 0 ? null : str9, (8096 & 256) != 0 ? null : str10, (8096 & 512) != 0 ? null : num, (8096 & 1024) != 0 ? null : num2, (8096 & 2048) != 0 ? null : numValueOf.intValue() != -1 ? numValueOf : null, (8096 & 4096) != 0 ? null : this.autoDispatchVodStreamId, (8096 & 8192) != 0 ? null : str, (8096 & 16384) != 0 ? false : false, (8096 & 32768) != 0 ? null : null)).addToBackStack("web_player").commitAllowingStateLoss();
        try {
            Result.Companion companion4 = Result.INSTANCE;
            WebBrowserFragment webBrowserFragment = this;
            Result.m11376constructorimpl(Boolean.valueOf(getParentFragmentManager().executePendingTransactions()));
        } catch (Throwable th) {
            Result.Companion companion5 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<String, String> buildBrowserPlayerHeaders(String currentUrl) {
        String url;
        UnifiedNetworkInterceptor unifiedNetworkInterceptor = UnifiedNetworkInterceptor.INSTANCE;
        BrowserTab currentTab = getCurrentTab();
        String str = (currentTab == null || (url = currentTab.getUrl()) == null) ? currentUrl : url;
        BrowserTab currentTab2 = getCurrentTab();
        return UnifiedNetworkInterceptor.buildUniversalHeaders$default(unifiedNetworkInterceptor, currentUrl, str, currentTab2 != null ? currentTab2.getDetectedPlayerIframeUrl() : null, null, 8, null);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() throws Throwable {
        CustomBottomNavBar bottomNavigation$app_release;
        super.onResume();
        GhostGeckoRuntimeManager.INSTANCE.registerListener(this.extensionListener);
        FragmentActivity activity = getActivity();
        FrameLayout frameLayout = null;
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null && (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) != null) {
            FrameLayout frameLayout2 = this.layoutWebViewContainer;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutWebViewContainer");
            } else {
                frameLayout = frameLayout2;
            }
            bottomNavigation$app_release.setNextFocusUpId(frameLayout.getId());
        }
        if (isHidden()) {
            return;
        }
        BrowserTab currentTab = getCurrentTab();
        if (currentTab != null) {
            if (currentTab.getNeedsProcessRecovery() || !currentTab.getSession().isOpen()) {
                recoverTabSession(currentTab);
            } else {
                currentTab.getSession().setActive(true);
                currentTab.getSession().setFocused(true);
            }
        }
        View view = getView();
        if (view != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda68
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.onResume$lambda$1(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onResume$lambda$1(WebBrowserFragment webBrowserFragment) {
        if (!webBrowserFragment.isAdded() || webBrowserFragment.isHidden()) {
            return;
        }
        webBrowserFragment.requestSafeInitialTabFocus(webBrowserFragment.getCurrentTab());
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles;
        CopyOnWriteArrayList<SniffedMedia> sniffedVideos;
        CustomBottomNavBar bottomNavigation$app_release;
        super.onPause();
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null && (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) != null) {
            bottomNavigation$app_release.setNextFocusUpId(-1);
        }
        stopAndPauseAllWebPlayback();
        if (this.isIncognitoMode || this.isAutoDispatchMode) {
            return;
        }
        BrowserTab currentTab = getCurrentTab();
        lastVisitedUrl = currentTab != null ? currentTab.getUrl() : null;
        CopyOnWriteArrayList<SniffedMedia> copyOnWriteArrayList = savedSniffedVideos;
        copyOnWriteArrayList.clear();
        BrowserTab currentTab2 = getCurrentTab();
        if (currentTab2 != null && (sniffedVideos = currentTab2.getSniffedVideos()) != null) {
            copyOnWriteArrayList.addAll(sniffedVideos);
        }
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> copyOnWriteArrayList2 = savedSniffedSubtitles;
        copyOnWriteArrayList2.clear();
        BrowserTab currentTab3 = getCurrentTab();
        if (currentTab3 == null || (sniffedSubtitles = currentTab3.getSniffedSubtitles()) == null) {
            return;
        }
        copyOnWriteArrayList2.addAll(sniffedSubtitles);
    }

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean hidden) throws Throwable {
        CustomBottomNavBar bottomNavigation$app_release;
        CustomBottomNavBar bottomNavigation$app_release2;
        super.onHiddenChanged(hidden);
        FrameLayout frameLayout = null;
        if (hidden) {
            if (this.isFullScreenWebMode) {
                toggleFullScreenWebMode(false);
            }
            FragmentActivity activity = getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null && (bottomNavigation$app_release2 = mainActivity.getBottomNavigation$app_release()) != null) {
                bottomNavigation$app_release2.setNextFocusUpId(-1);
            }
            OnBackPressedCallback onBackPressedCallback = this.browserBackCallback;
            if (onBackPressedCallback != null) {
                onBackPressedCallback.setEnabled(false);
            }
            stopAndPauseAllWebPlayback();
            if (this.isMouseModeActive) {
                toggleMouseMode$app_release(false);
            }
            for (BrowserTab browserTab : this.tabs) {
                browserTab.getGeckoView().setFocusable(false);
                browserTab.getGeckoView().setFocusableInTouchMode(false);
                browserTab.getGeckoView().clearFocus();
            }
            View view = getView();
            if (view != null) {
                view.clearFocus();
                return;
            }
            return;
        }
        FragmentActivity activity2 = getActivity();
        MainActivity mainActivity2 = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
        if (mainActivity2 != null && (bottomNavigation$app_release = mainActivity2.getBottomNavigation$app_release()) != null) {
            FrameLayout frameLayout2 = this.layoutWebViewContainer;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutWebViewContainer");
                frameLayout2 = null;
            }
            bottomNavigation$app_release.setNextFocusUpId(frameLayout2.getId());
        }
        GhostGeckoRuntimeManager.INSTANCE.registerListener(this.extensionListener);
        this.isPlayerTriggerInProgress = false;
        FrameLayout frameLayout3 = this.layoutExtractingOverlay;
        if (frameLayout3 != null) {
            if (frameLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutExtractingOverlay");
            } else {
                frameLayout = frameLayout3;
            }
            frameLayout.setVisibility(8);
        }
        OnBackPressedCallback onBackPressedCallback2 = this.browserBackCallback;
        if (onBackPressedCallback2 != null) {
            onBackPressedCallback2.setEnabled(true);
        }
        for (BrowserTab browserTab2 : this.tabs) {
            browserTab2.getGeckoView().setFocusable(true);
            browserTab2.getGeckoView().setFocusableInTouchMode(true);
        }
        final BrowserTab currentTab = getCurrentTab();
        if (currentTab == null) {
            focusTopBarSafe();
        } else if (currentTab.getNeedsProcessRecovery() || !currentTab.getSession().isOpen()) {
            recoverTabSession(currentTab);
        } else {
            currentTab.getGeckoView().setVisibility(0);
            currentTab.getSession().setActive(true);
            currentTab.getSession().setFocused(true);
            View view2 = getView();
            if (view2 != null) {
                view2.post(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda114
                    @Override // java.lang.Runnable
                    public final void run() throws Throwable {
                        WebBrowserFragment.onHiddenChanged$lambda$2(this.f$0, currentTab);
                    }
                });
            }
        }
        View view3 = getView();
        if (view3 != null) {
            view3.postDelayed(new Runnable() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda115
                @Override // java.lang.Runnable
                public final void run() {
                    WebBrowserFragment.onHiddenChanged$lambda$3(this.f$0);
                }
            }, 250L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHiddenChanged$lambda$2(WebBrowserFragment webBrowserFragment, BrowserTab browserTab) throws Throwable {
        if (webBrowserFragment.isAdded() && !webBrowserFragment.isHidden() && webBrowserFragment.getCurrentTab() == browserTab) {
            if (browserTab.getNeedsProcessRecovery() || !browserTab.getSession().isOpen()) {
                webBrowserFragment.recoverTabSession(browserTab);
                return;
            }
            try {
                Result.Companion companion = Result.INSTANCE;
                browserTab.getGeckoView().releaseSession();
                browserTab.getGeckoView().setSession(browserTab.getSession());
                browserTab.getSession().setActive(true);
                browserTab.getSession().setFocused(true);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            webBrowserFragment.requestSafeInitialTabFocus(browserTab);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHiddenChanged$lambda$3(WebBrowserFragment webBrowserFragment) {
        if (!webBrowserFragment.isAdded() || webBrowserFragment.isHidden()) {
            return;
        }
        FragmentActivity activity = webBrowserFragment.getActivity();
        View currentFocus = activity != null ? activity.getCurrentFocus() : null;
        if (currentFocus != null && currentFocus.getVisibility() == 0 && webBrowserFragment.isViewDescendantOf(currentFocus, webBrowserFragment.getView())) {
            return;
        }
        webBrowserFragment.requestSafeInitialTabFocus(webBrowserFragment.getCurrentTab());
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() throws Throwable {
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> sniffedSubtitles;
        CopyOnWriteArrayList<SniffedMedia> sniffedVideos;
        View view;
        CustomBottomNavBar bottomNavigation$app_release;
        if (this.isFullScreenWebMode) {
            FragmentActivity activity = getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null && (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) != null) {
                bottomNavigation$app_release.setVisibility(0);
            }
            this.isFullScreenWebMode = false;
        }
        AlertDialog alertDialog = this.cancelAutoDispatchDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        this.cancelAutoDispatchDialog = null;
        if (this.autoDispatchExtractorAcquired.compareAndSet(true, false)) {
            GhostGeckoRuntimeManager.INSTANCE.setAggressiveExtractorMode(false);
        }
        GhostGeckoRuntimeManager.INSTANCE.unregisterListener(this.extensionListener);
        this.longOkHandler.removeCallbacks(this.longOkRunnable);
        this.mouseTickerHandler.removeCallbacks(this.mouseTickerRunnable);
        Runnable runnable = this.downloadStripAutoHideRunnable;
        if (runnable != null && (view = this.layoutBrowserDownloadStrip) != null) {
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutBrowserDownloadStrip");
                view = null;
            }
            view.removeCallbacks(runnable);
        }
        this.downloadStripAutoHideRunnable = null;
        if (this.isIncognitoMode) {
            INSTANCE.clearSavedState();
        } else if (!this.isAutoDispatchMode) {
            BrowserTab currentTab = getCurrentTab();
            lastVisitedUrl = currentTab != null ? currentTab.getUrl() : null;
            CopyOnWriteArrayList<SniffedMedia> copyOnWriteArrayList = savedSniffedVideos;
            copyOnWriteArrayList.clear();
            BrowserTab currentTab2 = getCurrentTab();
            if (currentTab2 != null && (sniffedVideos = currentTab2.getSniffedVideos()) != null) {
                copyOnWriteArrayList.addAll(sniffedVideos);
            }
            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> copyOnWriteArrayList2 = savedSniffedSubtitles;
            copyOnWriteArrayList2.clear();
            BrowserTab currentTab3 = getCurrentTab();
            if (currentTab3 != null && (sniffedSubtitles = currentTab3.getSniffedSubtitles()) != null) {
                copyOnWriteArrayList2.addAll(sniffedSubtitles);
            }
        }
        IframeVideoExtractor iframeVideoExtractor = this.activeExtractor;
        if (iframeVideoExtractor != null) {
            iframeVideoExtractor.release();
        }
        this.activeExtractor = null;
        for (BrowserTab browserTab : this.tabs) {
            try {
                browserTab.getSession().stop();
                browserTab.getSession().setActive(false);
                browserTab.getGeckoView().releaseSession();
                browserTab.getSession().close();
                FrameLayout frameLayout = this.layoutWebViewContainer;
                if (frameLayout == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutWebViewContainer");
                    frameLayout = null;
                }
                frameLayout.removeView(browserTab.getGeckoView());
            } catch (Exception e) {
                Log.w(this.TAG, "onDestroyView destroy hatası: " + e.getMessage());
            }
        }
        this.tabs.clear();
        super.onDestroyView();
    }

    private final void hideKeyboard() {
        Context context = getContext();
        EditText editText = null;
        Object systemService = context != null ? context.getSystemService("input_method") : null;
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            EditText editText2 = this.etUrl;
            if (editText2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            } else {
                editText = editText2;
            }
            inputMethodManager.hideSoftInputFromWindow(editText.getWindowToken(), 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isAdOrPreviewMediaUrl(String lowerUrl) {
        if (isAdMediaUrl(lowerUrl)) {
            return true;
        }
        String str = lowerUrl;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "preview", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "trailer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "short_", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "teaser", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sample", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "thumb", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "banner", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "get_media", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/vast/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vpaid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "trafficjunky", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "exoclick", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "juicyads", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "adsystem", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "preroll", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "midroll", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "postroll", false, 2, (Object) null);
    }

    private final boolean isAdMediaUrl(String lowerUrl) {
        return UnifiedNetworkInterceptor.INSTANCE.isAdOrPreviewMediaUrl(lowerUrl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0016BC\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\b0\n¢\u0006\u0004\b\f\u0010\rJ\u0018\u0010\u000e\u001a\u00020\u00022\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000bH\u0016J\u0018\u0010\u0012\u001a\u00020\b2\u0006\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u000bH\u0016J\b\u0010\u0015\u001a\u00020\u000bH\u0016R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\b0\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;", "onItemClick", "Lkotlin/Function1;", "", "onDeleteClick", "Lkotlin/Function2;", "", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "getItemCount", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final class BrowserBookmarksAdapter extends RecyclerView.Adapter<ViewHolder> {
        private final List<BrowserBookmarkManager.BookmarkItem> items;
        private final Function2<BrowserBookmarkManager.BookmarkItem, Integer, Unit> onDeleteClick;
        private final Function1<BrowserBookmarkManager.BookmarkItem, Unit> onItemClick;

        /* JADX WARN: Multi-variable type inference failed */
        public BrowserBookmarksAdapter(List<BrowserBookmarkManager.BookmarkItem> items, Function1<? super BrowserBookmarkManager.BookmarkItem, Unit> onItemClick, Function2<? super BrowserBookmarkManager.BookmarkItem, ? super Integer, Unit> onDeleteClick) {
            Intrinsics.checkNotNullParameter(items, "items");
            Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
            Intrinsics.checkNotNullParameter(onDeleteClick, "onDeleteClick");
            this.items = items;
            this.onItemClick = onItemClick;
            this.onDeleteClick = onDeleteClick;
        }

        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\r\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u000f\u001a\u00020\u0010¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Landroid/view/View;)V", "contentContainer", "getContentContainer", "()Landroid/view/View;", "tvTitle", "Landroid/widget/TextView;", "getTvTitle", "()Landroid/widget/TextView;", "tvUrl", "getTvUrl", "btnDelete", "Landroid/widget/ImageButton;", "getBtnDelete", "()Landroid/widget/ImageButton;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class ViewHolder extends RecyclerView.ViewHolder {
            public static final int $stable = 8;
            private final ImageButton btnDelete;
            private final View contentContainer;
            private final TextView tvTitle;
            private final TextView tvUrl;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ViewHolder(View view) {
                super(view);
                Intrinsics.checkNotNullParameter(view, "view");
                View viewFindViewById = view.findViewById(R.id.layoutBookmarkItemContent);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.contentContainer = viewFindViewById;
                View viewFindViewById2 = view.findViewById(R.id.tvBookmarkTitle);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.tvTitle = (TextView) viewFindViewById2;
                View viewFindViewById3 = view.findViewById(R.id.tvBookmarkUrl);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
                this.tvUrl = (TextView) viewFindViewById3;
                View viewFindViewById4 = view.findViewById(R.id.btnDeleteBookmark);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
                this.btnDelete = (ImageButton) viewFindViewById4;
            }

            public final View getContentContainer() {
                return this.contentContainer;
            }

            public final TextView getTvTitle() {
                return this.tvTitle;
            }

            public final TextView getTvUrl() {
                return this.tvUrl;
            }

            public final ImageButton getBtnDelete() {
                return this.btnDelete;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_browser_bookmark, parent, false);
            Intrinsics.checkNotNull(viewInflate);
            return new ViewHolder(viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(final ViewHolder holder, int position) {
            Intrinsics.checkNotNullParameter(holder, "holder");
            final BrowserBookmarkManager.BookmarkItem bookmarkItem = this.items.get(position);
            holder.getTvTitle().setText(bookmarkItem.getTitle());
            holder.getTvUrl().setText(bookmarkItem.getUrl());
            holder.getContentContainer().setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WebBrowserFragment.BrowserBookmarksAdapter.onBindViewHolder$lambda$0(this.f$0, bookmarkItem, view);
                }
            });
            holder.getBtnDelete().setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WebBrowserFragment.BrowserBookmarksAdapter.onBindViewHolder$lambda$1(holder, this, bookmarkItem, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$0(BrowserBookmarksAdapter browserBookmarksAdapter, BrowserBookmarkManager.BookmarkItem bookmarkItem, View view) {
            browserBookmarksAdapter.onItemClick.invoke(bookmarkItem);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$1(ViewHolder viewHolder, BrowserBookmarksAdapter browserBookmarksAdapter, BrowserBookmarkManager.BookmarkItem bookmarkItem, View view) {
            int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition != -1) {
                browserBookmarksAdapter.onDeleteClick.invoke(bookmarkItem, Integer.valueOf(bindingAdapterPosition));
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.items.size();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\b\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001cBC\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\b0\n¢\u0006\u0004\b\f\u0010\rJ\u0018\u0010\u000e\u001a\u00020\u00022\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000bH\u0016J\u0018\u0010\u0012\u001a\u00020\b2\u0006\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u000bH\u0016J\b\u0010\u0015\u001a\u00020\u000bH\u0016J\u0018\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0002R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\b0\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;", "onItemClick", "Lkotlin/Function1;", "", "onDeleteClick", "Lkotlin/Function2;", "", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "getItemCount", "formatHistoryTimestamp", "", "context", "Landroid/content/Context;", "timestamp", "", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final class BrowserHistoryAdapter extends RecyclerView.Adapter<ViewHolder> {
        private final List<BrowserHistoryManager.BrowserHistoryItem> items;
        private final Function2<BrowserHistoryManager.BrowserHistoryItem, Integer, Unit> onDeleteClick;
        private final Function1<BrowserHistoryManager.BrowserHistoryItem, Unit> onItemClick;

        /* JADX WARN: Multi-variable type inference failed */
        public BrowserHistoryAdapter(List<BrowserHistoryManager.BrowserHistoryItem> items, Function1<? super BrowserHistoryManager.BrowserHistoryItem, Unit> onItemClick, Function2<? super BrowserHistoryManager.BrowserHistoryItem, ? super Integer, Unit> onDeleteClick) {
            Intrinsics.checkNotNullParameter(items, "items");
            Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
            Intrinsics.checkNotNullParameter(onDeleteClick, "onDeleteClick");
            this.items = items;
            this.onItemClick = onItemClick;
            this.onDeleteClick = onDeleteClick;
        }

        /* JADX INFO: compiled from: WebBrowserFragment.kt */
        @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\r\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u000f\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0011\u0010\u0011\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Landroid/view/View;)V", "contentContainer", "getContentContainer", "()Landroid/view/View;", "tvTitle", "Landroid/widget/TextView;", "getTvTitle", "()Landroid/widget/TextView;", "tvUrl", "getTvUrl", "tvTime", "getTvTime", "btnDelete", "Landroid/widget/ImageButton;", "getBtnDelete", "()Landroid/widget/ImageButton;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class ViewHolder extends RecyclerView.ViewHolder {
            public static final int $stable = 8;
            private final ImageButton btnDelete;
            private final View contentContainer;
            private final TextView tvTime;
            private final TextView tvTitle;
            private final TextView tvUrl;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ViewHolder(View view) {
                super(view);
                Intrinsics.checkNotNullParameter(view, "view");
                View viewFindViewById = view.findViewById(R.id.layoutHistoryItemContent);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.contentContainer = viewFindViewById;
                View viewFindViewById2 = view.findViewById(R.id.tvHistoryItemTitle);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.tvTitle = (TextView) viewFindViewById2;
                View viewFindViewById3 = view.findViewById(R.id.tvHistoryItemUrl);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
                this.tvUrl = (TextView) viewFindViewById3;
                View viewFindViewById4 = view.findViewById(R.id.tvHistoryItemTime);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
                this.tvTime = (TextView) viewFindViewById4;
                View viewFindViewById5 = view.findViewById(R.id.btnDeleteHistory);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
                this.btnDelete = (ImageButton) viewFindViewById5;
            }

            public final View getContentContainer() {
                return this.contentContainer;
            }

            public final TextView getTvTitle() {
                return this.tvTitle;
            }

            public final TextView getTvUrl() {
                return this.tvUrl;
            }

            public final TextView getTvTime() {
                return this.tvTime;
            }

            public final ImageButton getBtnDelete() {
                return this.btnDelete;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_browser_history, parent, false);
            Intrinsics.checkNotNull(viewInflate);
            return new ViewHolder(viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(final ViewHolder holder, int position) {
            Intrinsics.checkNotNullParameter(holder, "holder");
            final BrowserHistoryManager.BrowserHistoryItem browserHistoryItem = this.items.get(position);
            holder.getTvTitle().setText(browserHistoryItem.getTitle());
            holder.getTvUrl().setText(browserHistoryItem.getUrl());
            TextView tvTime = holder.getTvTime();
            Context context = holder.itemView.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            tvTime.setText(formatHistoryTimestamp(context, browserHistoryItem.getTimestamp()));
            holder.getContentContainer().setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$BrowserHistoryAdapter$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WebBrowserFragment.BrowserHistoryAdapter.onBindViewHolder$lambda$0(this.f$0, browserHistoryItem, view);
                }
            });
            holder.getBtnDelete().setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$BrowserHistoryAdapter$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WebBrowserFragment.BrowserHistoryAdapter.onBindViewHolder$lambda$1(holder, this, browserHistoryItem, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$0(BrowserHistoryAdapter browserHistoryAdapter, BrowserHistoryManager.BrowserHistoryItem browserHistoryItem, View view) {
            browserHistoryAdapter.onItemClick.invoke(browserHistoryItem);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$1(ViewHolder viewHolder, BrowserHistoryAdapter browserHistoryAdapter, BrowserHistoryManager.BrowserHistoryItem browserHistoryItem, View view) {
            int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition != -1) {
                browserHistoryAdapter.onDeleteClick.invoke(browserHistoryItem, Integer.valueOf(bindingAdapterPosition));
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.items.size();
        }

        private final String formatHistoryTimestamp(Context context, long timestamp) {
            if (System.currentTimeMillis() - timestamp < 60000) {
                String string = context.getString(R.string.ui_browser_history_just_now);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                return string;
            }
            Calendar calendar = Calendar.getInstance();
            Calendar calendar2 = Calendar.getInstance();
            calendar2.setTimeInMillis(timestamp);
            String str = new SimpleDateFormat("HH:mm", Locale.getDefault()).format(new Date(timestamp));
            if (calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
                String string2 = context.getString(R.string.ui_browser_history_today_format, str);
                Intrinsics.checkNotNull(string2);
                return string2;
            }
            if (calendar.get(1) == calendar2.get(1) && calendar.get(6) - calendar2.get(6) == 1) {
                String string3 = context.getString(R.string.ui_browser_history_yesterday_format, str);
                Intrinsics.checkNotNull(string3);
                return string3;
            }
            String str2 = new SimpleDateFormat("dd.MM.yyyy HH:mm", Locale.getDefault()).format(new Date(timestamp));
            Intrinsics.checkNotNull(str2);
            return str2;
        }
    }

    private final void setupWindowInsetsAndNotch(View view) {
        final View viewFindViewById = view.findViewById(R.id.browser_top_bar);
        if (viewFindViewById == null) {
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        final int i = (int) (6 * f);
        final int i2 = (int) (12 * f);
        final Function1 function1 = new Function1() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda42
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return WebBrowserFragment.setupWindowInsetsAndNotch$lambda$0(viewFindViewById, i2, i, i2, i, (WindowInsetsCompat) obj);
            }
        };
        ViewCompat.setOnApplyWindowInsetsListener(view, new OnApplyWindowInsetsListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda43
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view2, WindowInsetsCompat windowInsetsCompat) {
                return WebBrowserFragment.setupWindowInsetsAndNotch$lambda$1(function1, view2, windowInsetsCompat);
            }
        });
        WindowInsetsCompat rootWindowInsets = ViewCompat.getRootWindowInsets(view);
        if (rootWindowInsets != null) {
            function1.invoke(rootWindowInsets);
        }
        ViewCompat.requestApplyInsets(view);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupWindowInsetsAndNotch$lambda$0(View view, int i, int i2, int i3, int i4, WindowInsetsCompat windowInsetsCompat) {
        if (windowInsetsCompat != null) {
            Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.displayCutout() | WindowInsetsCompat.Type.statusBars());
            Intrinsics.checkNotNullExpressionValue(insets, "getInsets(...)");
            view.setPaddingRelative(i + insets.left, i2 + insets.top, i3 + insets.right, i4);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat setupWindowInsetsAndNotch$lambda$1(Function1 function1, View view, WindowInsetsCompat insets) {
        Intrinsics.checkNotNullParameter(view, "<unused var>");
        Intrinsics.checkNotNullParameter(insets, "insets");
        function1.invoke(insets);
        return insets;
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        updateTopBarLayoutForOrientation(newConfig.orientation == 2);
        View view = getView();
        if (view != null) {
            ViewCompat.requestApplyInsets(view);
        }
    }

    private final void updateTopBarLayoutForOrientation(boolean isLandscape) {
        View view;
        FrameLayout frameLayout;
        FrameLayout frameLayout2;
        View view2;
        View view3;
        LinearLayout linearLayout;
        View view4;
        ViewGroup viewGroup;
        View view5 = this.layoutTopBarSingleRow;
        ViewGroup viewGroup2 = view5 instanceof ViewGroup ? (ViewGroup) view5 : null;
        if (viewGroup2 == null || (view = this.layoutTopBarPortraitRow) == null || (frameLayout = this.slotUrlBarLandscape) == null || (frameLayout2 = this.slotUrlBarPortrait) == null || (view2 = this.layoutNavButtons) == null || (view3 = this.layoutActionButtons) == null || (linearLayout = this.layoutPortraitButtonsHost) == null || (view4 = this.layoutUrlBarContainer) == null) {
            return;
        }
        if (isLandscape) {
            view.setVisibility(8);
            viewGroup2.setVisibility(0);
            if (!Intrinsics.areEqual(view4.getParent(), frameLayout)) {
                ViewParent parent = view4.getParent();
                ViewGroup viewGroup3 = parent instanceof ViewGroup ? (ViewGroup) parent : null;
                if (viewGroup3 != null) {
                    viewGroup3.removeView(view4);
                }
                frameLayout.addView(view4, new FrameLayout.LayoutParams(-1, -1));
            }
            if (!Intrinsics.areEqual(view2.getParent(), viewGroup2)) {
                ViewParent parent2 = view2.getParent();
                ViewGroup viewGroup4 = parent2 instanceof ViewGroup ? (ViewGroup) parent2 : null;
                if (viewGroup4 != null) {
                    viewGroup4.removeView(view2);
                }
                viewGroup2.addView(view2, 0);
            }
            if (Intrinsics.areEqual(view3.getParent(), viewGroup2)) {
                return;
            }
            ViewParent parent3 = view3.getParent();
            viewGroup = parent3 instanceof ViewGroup ? (ViewGroup) parent3 : null;
            if (viewGroup != null) {
                viewGroup.removeView(view3);
            }
            viewGroup2.addView(view3);
            return;
        }
        viewGroup2.setVisibility(8);
        view.setVisibility(0);
        if (!Intrinsics.areEqual(view4.getParent(), frameLayout2)) {
            ViewParent parent4 = view4.getParent();
            ViewGroup viewGroup5 = parent4 instanceof ViewGroup ? (ViewGroup) parent4 : null;
            if (viewGroup5 != null) {
                viewGroup5.removeView(view4);
            }
            frameLayout2.addView(view4, new FrameLayout.LayoutParams(-1, -1));
        }
        if (!Intrinsics.areEqual(view2.getParent(), linearLayout)) {
            ViewParent parent5 = view2.getParent();
            ViewGroup viewGroup6 = parent5 instanceof ViewGroup ? (ViewGroup) parent5 : null;
            if (viewGroup6 != null) {
                viewGroup6.removeView(view2);
            }
            linearLayout.addView(view2, 0);
        }
        if (Intrinsics.areEqual(view3.getParent(), linearLayout)) {
            return;
        }
        ViewParent parent6 = view3.getParent();
        viewGroup = parent6 instanceof ViewGroup ? (ViewGroup) parent6 : null;
        if (viewGroup != null) {
            viewGroup.removeView(view3);
        }
        linearLayout.addView(view3);
    }

    private final void updateTabCounterBadge() {
        TextView textView = this.tvBrowserTabCount;
        if (textView != null) {
            textView.setText(String.valueOf(this.tabs.size()));
        }
        View view = this.layoutTabBarRow;
        if (view != null) {
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutTabBarRow");
                view = null;
            }
            view.setVisibility(this.tabs.size() > 1 ? 0 : 8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showTabSwitcherDialog() {
        Context context = getContext();
        if (context == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_browser_tabs, (ViewGroup) null);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        TextView textView = (TextView) viewInflate.findViewById(R.id.tv_dialog_tabs_header);
        Button button = (Button) viewInflate.findViewById(R.id.btn_dialog_new_tab);
        ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.btn_close_tabs_dialog);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.layout_dialog_tabs_container);
        Button button2 = (Button) viewInflate.findViewById(R.id.btn_dialog_close_all_tabs);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda69
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WebBrowserFragment.showTabSwitcherDialog$lambda$1(alertDialogCreate, this, view);
            }
        });
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda70
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda71
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                WebBrowserFragment.showTabSwitcherDialog$lambda$3(this.f$0, alertDialogCreate, view);
            }
        });
        showTabSwitcherDialog$refreshList(linearLayout, textView, this, button2, context, alertDialogCreate);
        alertDialogCreate.show();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r8v3 */
    private static final void showTabSwitcherDialog$refreshList(final LinearLayout linearLayout, TextView textView, WebBrowserFragment webBrowserFragment, Button button, Context context, final AlertDialog alertDialog) {
        Context context2;
        String string;
        Object objM11376constructorimpl;
        final WebBrowserFragment webBrowserFragment2 = webBrowserFragment;
        linearLayout.removeAllViews();
        final TextView textView2 = textView;
        textView2.setText(webBrowserFragment2.getString(R.string.ui_browser_tabs_header_count_format, Integer.valueOf(webBrowserFragment2.tabs.size())));
        ?? r8 = 0;
        final Button button2 = button;
        button2.setVisibility(webBrowserFragment2.tabs.size() > 1 ? 0 : 8);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        final int i = 0;
        for (Object obj : webBrowserFragment2.tabs) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            BrowserTab browserTab = (BrowserTab) obj;
            View viewInflate = layoutInflaterFrom.inflate(R.layout.item_browser_tab_dialog, linearLayout, (boolean) r8);
            TextView textView3 = (TextView) viewInflate.findViewById(R.id.tv_dialog_tab_title);
            TextView textView4 = (TextView) viewInflate.findViewById(R.id.tv_dialog_tab_url);
            TextView textView5 = (TextView) viewInflate.findViewById(R.id.tv_dialog_tab_active_badge);
            ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.btn_dialog_tab_close);
            if (i == webBrowserFragment2.activeTabIndex) {
                textView5.setVisibility(r8);
                context2 = context;
                viewInflate.setBackground(ContextCompat.getDrawable(context2, R.drawable.bg_osd_btn_accent_soft));
                textView3.setTextColor(Color.parseColor("#00E5FF"));
            } else {
                context2 = context;
            }
            if (INSTANCE.isHomePage(browserTab.getUrl())) {
                string = webBrowserFragment2.getString(R.string.ui_ana_sayfa);
            } else if (!StringsKt.isBlank(browserTab.getTitle()) && !Intrinsics.areEqual(browserTab.getTitle(), "about:blank")) {
                string = browserTab.getTitle();
            } else if (StringsKt.isBlank(browserTab.getUrl()) || Intrinsics.areEqual(browserTab.getUrl(), "about:blank")) {
                string = webBrowserFragment2.getString(R.string.ui_browser_new_tab);
            } else {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    String host = Uri.parse(browserTab.getUrl()).getHost();
                    if (host == null) {
                        host = browserTab.getUrl();
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(host);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                String url = browserTab.getUrl();
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = url;
                }
                string = (String) objM11376constructorimpl;
            }
            Intrinsics.checkNotNull(string);
            textView3.setText(i2 + ". " + string);
            textView4.setText(INSTANCE.isHomePage(browserTab.getUrl()) ? "gunestv://home" : browserTab.getUrl());
            viewInflate.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws Throwable {
                    WebBrowserFragment.showTabSwitcherDialog$refreshList$lambda$0$1(alertDialog, webBrowserFragment2, i, view);
                }
            });
            final Context context3 = context2;
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WebBrowserFragment$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws Throwable {
                    WebBrowserFragment.showTabSwitcherDialog$refreshList$lambda$0$2(this.f$0, i, alertDialog, linearLayout, textView2, button2, context3, view);
                }
            });
            linearLayout.addView(viewInflate);
            textView2 = textView;
            webBrowserFragment2 = webBrowserFragment;
            button2 = button;
            i = i2;
            r8 = 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showTabSwitcherDialog$refreshList$lambda$0$1(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment, int i, View view) throws Throwable {
        alertDialog.dismiss();
        webBrowserFragment.switchToTab(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showTabSwitcherDialog$refreshList$lambda$0$2(WebBrowserFragment webBrowserFragment, int i, AlertDialog alertDialog, LinearLayout linearLayout, TextView textView, Button button, Context context, View view) throws Throwable {
        webBrowserFragment.closeTab(i);
        if (webBrowserFragment.tabs.isEmpty()) {
            alertDialog.dismiss();
        } else {
            showTabSwitcherDialog$refreshList(linearLayout, textView, webBrowserFragment, button, context, alertDialog);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showTabSwitcherDialog$lambda$1(AlertDialog alertDialog, WebBrowserFragment webBrowserFragment, View view) {
        alertDialog.dismiss();
        createNewTab$default(webBrowserFragment, DEFAULT_HOME_URL, true, false, null, 12, null);
        EditText editText = webBrowserFragment.etUrl;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etUrl");
            editText = null;
        }
        editText.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showTabSwitcherDialog$lambda$3(WebBrowserFragment webBrowserFragment, AlertDialog alertDialog, View view) throws Throwable {
        while (webBrowserFragment.tabs.size() > 1) {
            webBrowserFragment.closeTab(webBrowserFragment.tabs.size() - 1);
        }
        webBrowserFragment.closeTab(0);
        alertDialog.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isAdOrSpamUrl(String url) {
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it = ad_video_domains.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        List<String> list = this.POPUP_AD_PATTERNS;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it2 = list.iterator();
            while (it2.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it2.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        return false;
    }
}
