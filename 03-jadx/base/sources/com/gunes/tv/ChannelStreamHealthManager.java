package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import fi.iki.elonen.NanoHTTPD;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.net.SocketTimeoutException;
import java.net.URI;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IndexedValue;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableDeferred;
import kotlinx.coroutines.CompletableDeferredKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.DisposableHandle;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.TimeoutKt;
import kotlinx.coroutines.sync.Semaphore;
import kotlinx.coroutines.sync.SemaphoreKt;
import okhttp3.Call;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Ô\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010$\n\u0002\b \n\u0002\u0010\"\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\bÇ\u0002\u0018\u00002\u00020\u0001:\u0002¾\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\r\u0010 \u001a\u00020\tH\u0000¢\u0006\u0002\b!J\r\u00103\u001a\u000204H\u0000¢\u0006\u0002\b5J\u001a\u00106\u001a\u00020\u00052\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u00108\u001a\u00020\u0005H\u0002J\u0010\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020(H\u0002J\u0010\u0010<\u001a\u0004\u0018\u00010(2\u0006\u0010=\u001a\u00020\u0005J\u0010\u0010>\u001a\u00020\u00152\b\u0010;\u001a\u0004\u0018\u00010(J*\u0010?\u001a\u0002042\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010D\u001a\u00020\u0005J6\u0010E\u001a\u0002042\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010F\u001a\u00020\u00052\n\b\u0002\u0010G\u001a\u0004\u0018\u00010\u0005J6\u0010H\u001a\u0002042\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010I\u001a\u00020\u00052\n\b\u0002\u0010G\u001a\u0004\u0018\u00010\u0005J$\u0010J\u001a\u0004\u0018\u00010K2\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ$\u0010L\u001a\u0004\u0018\u00010K2\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ$\u0010M\u001a\u0004\u0018\u00010K2\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ(\u0010N\u001a\b\u0012\u0004\u0012\u00020K0O2\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ\u0010\u0010P\u001a\u00020\u00152\u0006\u0010Q\u001a\u00020RH\u0002J\u0018\u0010S\u001a\u00020\u00152\u0006\u0010B\u001a\u00020C2\b\u0010=\u001a\u0004\u0018\u00010\u0005J\u001e\u0010T\u001a\u00020\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010U\u001a\u00020K2\u0006\u0010V\u001a\u00020\u0015J<\u0010W\u001a\u0002042\u0006\u0010@\u001a\u00020A2\u0006\u00107\u001a\u00020\u00052\f\u0010X\u001a\b\u0012\u0004\u0012\u00020C0O2\u0016\b\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010ZJ<\u0010[\u001a\u0002042\u0006\u0010@\u001a\u00020A2\u0006\u00107\u001a\u00020\u00052\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010ZH\u0082@¢\u0006\u0002\u0010\\J\u000e\u0010]\u001a\u00020\u00052\u0006\u0010=\u001a\u00020\u0005J\u0016\u0010^\u001a\u00020:2\u0006\u0010_\u001a\u00020\u00052\u0006\u0010`\u001a\u00020\u0005J\u001a\u0010a\u001a\u0004\u0018\u00010\u00052\u0006\u0010=\u001a\u00020\u00052\u0006\u0010b\u001a\u00020\u0005H\u0002J\u0012\u0010c\u001a\u0004\u0018\u00010\u00052\u0006\u0010=\u001a\u00020\u0005H\u0002J\u0010\u0010d\u001a\u0002042\b\u00108\u001a\u0004\u0018\u00010\u0005J\u0006\u0010e\u001a\u000204J\u001f\u0010f\u001a\u00020:2\b\u0010g\u001a\u0004\u0018\u00010\u00052\u0006\u0010h\u001a\u00020\u0005H\u0000¢\u0006\u0002\biJ\u0015\u0010j\u001a\u00020:2\u0006\u0010=\u001a\u00020\u0005H\u0000¢\u0006\u0002\bkJ\u0015\u0010l\u001a\u00020:2\u0006\u0010=\u001a\u00020\u0005H\u0000¢\u0006\u0002\bmJ.\u0010n\u001a\u0004\u0018\u0001Ho\"\u0004\b\u0000\u0010o2\u0006\u0010p\u001a\u00020\t2\u000e\u0010q\u001a\n\u0012\u0006\u0012\u0004\u0018\u0001Ho0\u001bH\u0082@¢\u0006\u0002\u0010rJ'\u0010s\u001a\u0002042\u0006\u0010t\u001a\u00020\u00052\u0006\u0010;\u001a\u00020(2\b\b\u0002\u0010u\u001a\u00020:H\u0000¢\u0006\u0002\bvJD\u0010w\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0016\b\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\b\b\u0002\u0010p\u001a\u00020\t2\n\b\u0002\u00107\u001a\u0004\u0018\u00010\u0005H\u0086@¢\u0006\u0002\u0010xJt\u0010y\u001a\u0004\u0018\u00010K2\u0006\u0010B\u001a\u00020C2\f\u0010z\u001a\b\u0012\u0004\u0012\u00020\u00050{2\u0016\b\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\n\b\u0002\u0010|\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010}\u001a\u00020:2\b\b\u0002\u0010p\u001a\u00020\t2\n\b\u0002\u00107\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010~\u001a\u00020:H\u0086@¢\u0006\u0002\u0010\u007fJy\u0010\u0080\u0001\u001a\u0004\u0018\u00010+2\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010|\u001a\u00020\u00052\u0016\b\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\b\b\u0002\u0010}\u001a\u00020:2\b\b\u0002\u0010u\u001a\u00020:2\u001e\b\u0002\u0010\u0081\u0001\u001a\u0017\u0012\n\u0012\b\u0012\u0004\u0012\u00020(0O\u0012\u0004\u0012\u000204\u0018\u00010\u0082\u0001Je\u0010\u0083\u0001\u001a\u0002042\b\u0010@\u001a\u0004\u0018\u00010A2\b\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0016\b\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\b\b\u0002\u0010u\u001a\u00020:2\u001e\b\u0002\u0010\u0081\u0001\u001a\u0017\u0012\n\u0012\b\u0012\u0004\u0012\u00020(0O\u0012\u0004\u0012\u000204\u0018\u00010\u0082\u0001JN\u0010\u0084\u0001\u001a\u00020:2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0016\b\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\b\b\u0002\u0010p\u001a\u00020\t2\n\b\u0002\u00107\u001a\u0004\u0018\u00010\u0005H\u0086@¢\u0006\u0003\u0010\u0085\u0001J`\u0010\u0086\u0001\u001a\u00020(2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\b\b\u0002\u0010u\u001a\u00020:2\b\b\u0002\u0010}\u001a\u00020:2\n\b\u0002\u00107\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010~\u001a\u00020:H\u0082@¢\u0006\u0003\u0010\u0087\u0001J;\u0010\u0088\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010ZH\u0002J4\u0010\u0089\u0001\u001a\u00030\u008a\u00012\u0006\u0010=\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u000b\b\u0002\u0010\u008c\u0001\u001a\u0004\u0018\u00010\u0005H\u0002JY\u0010\u008d\u0001\u001a\u00020(2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\b\b\u0002\u0010}\u001a\u00020:2\n\b\u0002\u00107\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010~\u001a\u00020:H\u0080@¢\u0006\u0006\b\u008e\u0001\u0010\u008f\u0001JP\u0010\u0090\u0001\u001a\u00020(2\u0006\u0010t\u001a\u00020\u00052\u0013\u0010\u0091\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0006\u0010}\u001a\u00020:2\u0007\u0010\u0092\u0001\u001a\u00020\t2\u0007\u0010\u0093\u0001\u001a\u00020\u00152\u0007\u0010\u0094\u0001\u001a\u00020\tH\u0082@¢\u0006\u0003\u0010\u0095\u0001JI\u0010\u0096\u0001\u001a\u00030\u0097\u00012\u0007\u0010\u0098\u0001\u001a\u00020\u00052\u0007\u0010\u0099\u0001\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0006\u0010}\u001a\u00020:2\u0007\u0010\u0092\u0001\u001a\u00020\tH\u0082@¢\u0006\u0003\u0010\u009a\u0001JG\u0010\u009b\u0001\u001a\u0002Ho\"\u0004\b\u0000\u0010o2\b\u0010\u009c\u0001\u001a\u00030\u009d\u00012%\u0010q\u001a!\b\u0001\u0012\u0005\u0012\u00030\u009f\u0001\u0012\u000b\u0012\t\u0012\u0004\u0012\u0002Ho0 \u0001\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u009e\u0001H\u0082@¢\u0006\u0003\u0010¡\u0001J9\u0010¢\u0001\u001a\u0004\u0018\u00010\u00052\u0007\u0010£\u0001\u001a\u00020\u00052\u0007\u0010¤\u0001\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050ZH\u0082@¢\u0006\u0003\u0010¥\u0001JI\u0010¦\u0001\u001a\u00020(2\u0007\u0010§\u0001\u001a\u00020\u00052\u0007\u0010¨\u0001\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0007\u0010©\u0001\u001a\u00020\u00152\u0007\u0010ª\u0001\u001a\u00020\tH\u0082@¢\u0006\u0003\u0010«\u0001J\u001f\u0010¬\u0001\u001a\u00030\u00ad\u00012\n\u0010®\u0001\u001a\u0005\u0018\u00010¯\u00012\u0007\u0010°\u0001\u001a\u00020\u0015H\u0002J*\u0010±\u0001\u001a\u0005\u0018\u00010\u00ad\u00012\n\u0010®\u0001\u001a\u0005\u0018\u00010¯\u00012\u0007\u0010°\u0001\u001a\u00020\u00152\u0007\u0010²\u0001\u001a\u00020\tH\u0002J\u0014\u0010³\u0001\u001a\u0004\u0018\u00010\u00052\u0007\u0010´\u0001\u001a\u00020\u0005H\u0002J\u001d\u0010µ\u0001\u001a\u0004\u0018\u00010\u00052\u0007\u0010¶\u0001\u001a\u00020\u00052\u0007\u0010¤\u0001\u001a\u00020\u0005H\u0002J\u001b\u0010·\u0001\u001a\u00020\u00052\u0007\u0010¸\u0001\u001a\u00020\u00052\u0007\u0010¹\u0001\u001a\u00020\u0005H\u0002J$\u0010º\u0001\u001a\u0002042\b\u0010@\u001a\u0004\u0018\u00010A2\u0007\u0010»\u0001\u001a\u00020\u00052\u0006\u0010=\u001a\u00020\u0005H\u0002J\u001e\u0010¼\u0001\u001a\u0004\u0018\u00010\u00052\b\u0010@\u001a\u0004\u0018\u00010A2\u0007\u0010»\u0001\u001a\u00020\u0005H\u0002J\u001c\u0010½\u0001\u001a\u0002042\b\u0010@\u001a\u0004\u0018\u00010A2\u0007\u0010»\u0001\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000R \u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\t0\u001bX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u001d\"\u0004\b\u001e\u0010\u001fR\u000e\u0010\"\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020(0'X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010)\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050'X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010+X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010,\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020+0'X\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010-\u001a\u00020.8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b1\u00102\u001a\u0004\b/\u00100¨\u0006¿\u0001"}, d2 = {"Lcom/gunes/tv/ChannelStreamHealthManager;", "", "<init>", "()V", "TAG", "", "PREFS_NAME", "KEY_PREFERRED_PREFIX", "HEALTHY_TTL_MS", "", "WEB_IFRAME_TTL_MS", "DEGRADED_TTL_MS", "UNHEALTHY_TTL_MS", "PERSISTED_PREF_TTL_MS", "PROBE_CONNECT_TIMEOUT_MS", "PROBE_READ_TIMEOUT_MS", "DEEP_RESOLVE_TIMEOUT_MS", "DEEP_FAILOVER_TIMEOUT_MS", "WEB_IFRAME_FAST_MARKER", "WEB_IFRAME_TIER2_MARKER", "MAX_CONCURRENT_BACKGROUND_PROBES", "", "MAX_INITIAL_AUDIT_CHANNELS", "SEGMENT_PROBE_MAX_BYTES", "SEGMENT_PROBE_MAX_DURATION_MS", "SLOW_STREAM_KBPS_THRESHOLD", "elapsedRealtimeProvider", "Lkotlin/Function0;", "getElapsedRealtimeProvider$app_release", "()Lkotlin/jvm/functions/Function0;", "setElapsedRealtimeProvider$app_release", "(Lkotlin/jvm/functions/Function0;)V", "currentElapsedRealtimeMs", "currentElapsedRealtimeMs$app_release", "scope", "Lkotlinx/coroutines/CoroutineScope;", "probeSemaphore", "Lkotlinx/coroutines/sync/Semaphore;", "healthMap", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/gunes/tv/StreamHealthRecord;", "preferredUrlMap", "activeAuditJob", "Lkotlinx/coroutines/Job;", "activeChannelProbeJobs", "probeClient", "Lokhttp3/OkHttpClient;", "getProbeClient", "()Lokhttp3/OkHttpClient;", "probeClient$delegate", "Lkotlin/Lazy;", "clearAllForTesting", "", "clearAllForTesting$app_release", "buildChannelKey", "providerId", "channelId", "isRecordFresh", "", "record", "getHealthRecord", ImagesContract.URL, "computeHealthScore", "markPlaybackSuccess", "context", "Landroid/content/Context;", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "workingUrl", "markPlaybackDegraded", "degradedUrl", "reason", "markPlaybackFailure", "failedUrl", "getPreferredOrBestSource", "Lcom/gunes/tv/ChannelStreamSource;", "getKnownPreferredSource", "getBestAlreadyHealthySource", "getOrderedSourcesForChannel", "", "statusRank", NotificationCompat.CATEGORY_STATUS, "Lcom/gunes/tv/StreamHealthStatus;", "getOriginalSourceIndex", "getSourceDisplayLabel", "source", "originalIndex", "scheduleProviderHealthAudit", "channels", "providerHeaders", "", "auditSingleChannel", "(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "extractHost", "sharesSingleSessionIdentity", "urlA", "urlB", "extractQueryParam", "key", "extractXtreamCredentialKey", "cancelActiveRace", "cancelAllActiveRaces", "isHtmlResponsePayload", "contentType", "bodySnippet", "isHtmlResponsePayload$app_release", "looksLikeWebPageOrIframeUrl", "looksLikeWebPageOrIframeUrl$app_release", "needsDeepResolveBudget", "needsDeepResolveBudget$app_release", "runBlockingWithTimeout", "T", "timeoutMs", "block", "(JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "storeProbeResult", "cleanUrl", "forceRefresh", "storeProbeResult$app_release", "resolveFastestSourcePreFlight", "(Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "findFirstHealthyBackupSource", "triedUrls", "", "activeUrl", "measureSegmentSpeed", "allowDeepResolve", "(Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "probeBackupSourcesPostTune", "onComplete", "Lkotlin/Function1;", "probeAllSourcesForChannelAsync", "preWarmSourceForSeamlessSwitch", "(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "probeSourceWithPermit", "(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "buildProbeHeaders", "buildRequest", "Lokhttp3/Request;", "headers", "rangeHeader", "performHttpProbe", "performHttpProbe$app_release", "(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveAndProbeHtmlIframe", "baseHeaders", "startMs", "fallbackHttpCode", "fallbackLatencyMs", "(Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "probeDirectMediaUrl", "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;", "reportUrl", "targetUrl", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "executeCancelable", NotificationCompat.CATEGORY_CALL, "Lokhttp3/Call;", "Lkotlin/Function2;", "Lokhttp3/Response;", "Lkotlin/coroutines/Continuation;", "(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveHlsSegmentUrlForSpeedProbe", "manifestText", "manifestUrl", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "measureSegmentDownloadRecord", "sourceUrl", "segmentUrl", "stage1Code", "stage1LatencyMs", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "readBoundedBytes", "", "stream", "Ljava/io/InputStream;", "maxBytes", "readBoundedBytesWithTimeBudget", "maxDurationMs", "extractFirstPlaylistCandidate", "masterManifest", "extractLastMediaSegmentUrl", "mediaManifest", "resolveRelativeUrl", "baseUrl", TypedValues.AttributesType.S_TARGET, "persistPreferredUrl", "channelKey", "loadPersistedPreferredUrl", "clearPersistedPreferredUrl", "DirectProbeOutcome", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelStreamHealthManager {
    private static final long DEEP_FAILOVER_TIMEOUT_MS = 7500;
    private static final long DEEP_RESOLVE_TIMEOUT_MS = 6000;
    private static final long DEGRADED_TTL_MS = 240000;
    private static final long HEALTHY_TTL_MS = 900000;
    private static final String KEY_PREFERRED_PREFIX = "pref_url_";
    private static final int MAX_CONCURRENT_BACKGROUND_PROBES = 4;
    private static final int MAX_INITIAL_AUDIT_CHANNELS = 40;
    private static final long PERSISTED_PREF_TTL_MS = 3600000;
    private static final String PREFS_NAME = "channel_stream_health_prefs";
    private static final long PROBE_CONNECT_TIMEOUT_MS = 3000;
    private static final long PROBE_READ_TIMEOUT_MS = 4000;
    private static final int SEGMENT_PROBE_MAX_BYTES = 262144;
    private static final long SEGMENT_PROBE_MAX_DURATION_MS = 1600;
    private static final int SLOW_STREAM_KBPS_THRESHOLD = 1200;
    private static final String TAG = "StreamHealthMgr";
    private static final long UNHEALTHY_TTL_MS = 180000;
    private static final String WEB_IFRAME_FAST_MARKER = "Web/Iframe";
    private static final String WEB_IFRAME_TIER2_MARKER = "Oynatınca çözülür";
    private static final long WEB_IFRAME_TTL_MS = 600000;
    private static Job activeAuditJob;
    public static final ChannelStreamHealthManager INSTANCE = new ChannelStreamHealthManager();
    private static Function0<Long> elapsedRealtimeProvider = new Function0() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda2
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return Long.valueOf(SystemClock.elapsedRealtime());
        }
    };
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));
    private static final Semaphore probeSemaphore = SemaphoreKt.Semaphore$default(4, 0, 2, null);
    private static final ConcurrentHashMap<String, StreamHealthRecord> healthMap = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, String> preferredUrlMap = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Job> activeChannelProbeJobs = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: probeClient$delegate, reason: from kotlin metadata */
    private static final Lazy probeClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda3
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelStreamHealthManager.probeClient_delegate$lambda$0();
        }
    });
    public static final int $stable = 8;

    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[StreamHealthStatus.values().length];
            try {
                iArr[StreamHealthStatus.HEALTHY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[StreamHealthStatus.WEB_IFRAME.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[StreamHealthStatus.DEGRADED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[StreamHealthStatus.UNHEALTHY.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[StreamHealthStatus.PROBING.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[StreamHealthStatus.UNKNOWN.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$executeCancelable$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0}, l = {1691}, m = "executeCancelable", n = {NotificationCompat.CATEGORY_CALL, "block", "handle", "resp", "$i$a$-use-ChannelStreamHealthManager$executeCancelable$2"}, s = {"L$0", "L$1", "L$2", "L$4", "I$0"}, v = 1)
    static final class AnonymousClass1<T> extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.executeCancelable(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$measureSegmentDownloadRecord$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0}, l = {1741}, m = "measureSegmentDownloadRecord", n = {"sourceUrl", "segmentUrl", "headers", "segCall", "stage1Code", "stage1LatencyMs"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "J$0"}, v = 1)
    static final class C05671 extends ContinuationImpl {
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C05671(Continuation<? super C05671> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.measureSegmentDownloadRecord(null, null, null, 0, 0L, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$probeDirectMediaUrl$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {1429, 1671, 1675}, m = "probeDirectMediaUrl", n = {"reportUrl", "targetUrl", "headers", "rangeHeader", NotificationCompat.CATEGORY_CALL, "manifestTextForSpeedProbe", "finalManifestUrl", "detectedHlsManifestAtRuntime", "stage1Code", "stage1Latency", "measureSegmentSpeed", "startMs", "isHlsLike", "reportUrl", "targetUrl", "headers", "rangeHeader", NotificationCompat.CATEGORY_CALL, "manifestTextForSpeedProbe", "finalManifestUrl", "detectedHlsManifestAtRuntime", "stage1Code", "stage1Latency", "stage1Outcome", "stage1Result", "manifestText", "measureSegmentSpeed", "startMs", "isHlsLike", "reportUrl", "targetUrl", "headers", "rangeHeader", NotificationCompat.CATEGORY_CALL, "manifestTextForSpeedProbe", "finalManifestUrl", "detectedHlsManifestAtRuntime", "stage1Code", "stage1Latency", "stage1Outcome", "stage1Result", "manifestText", "segmentUrl", "measureSegmentSpeed", "startMs", "isHlsLike"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "Z$0", "J$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "Z$0", "J$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "Z$0", "J$0", "I$0"}, v = 1)
    static final class C05701 extends ContinuationImpl {
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C05701(Continuation<? super C05701> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.probeDirectMediaUrl(null, null, null, false, 0L, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$probeSourceWithPermit$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {1954, 1082}, m = "probeSourceWithPermit", n = {"source", TvContractCompat.PARAM_CHANNEL, "providerHeaders", "providerId", "cleanUrl", "previousStatus", "$this$withPermit$iv", "forceRefresh", "measureSegmentSpeed", "allowDeepResolve", "$i$f$withPermit", "source", TvContractCompat.PARAM_CHANNEL, "providerHeaders", "providerId", "cleanUrl", "previousStatus", "$this$withPermit$iv", "forceRefresh", "measureSegmentSpeed", "allowDeepResolve", "$i$f$withPermit", "$i$a$-withPermit-ChannelStreamHealthManager$probeSourceWithPermit$3"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "Z$0", "Z$1", "Z$2", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "Z$0", "Z$1", "Z$2", "I$0", "I$1"}, v = 1)
    static final class C05711 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        boolean Z$0;
        boolean Z$1;
        boolean Z$2;
        int label;
        /* synthetic */ Object result;

        C05711(Continuation<? super C05711> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.probeSourceWithPermit(null, null, null, false, false, null, false, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1}, l = {1345, 1363}, m = "resolveAndProbeHtmlIframe", n = {"cleanUrl", "baseHeaders", "measureSegmentSpeed", "startMs", "fallbackHttpCode", "fallbackLatencyMs", "cleanUrl", "baseHeaders", "candidate", "resolvedHeaders", "measureSegmentSpeed", "startMs", "fallbackHttpCode", "fallbackLatencyMs"}, s = {"L$0", "L$1", "Z$0", "J$0", "I$0", "J$1", "L$0", "L$1", "L$2", "L$3", "Z$0", "J$0", "I$0", "J$1"}, v = 1)
    static final class C05721 extends ContinuationImpl {
        int I$0;
        long J$0;
        long J$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C05721(Continuation<? super C05721> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.resolveAndProbeHtmlIframe(null, null, false, 0L, 0, 0L, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0}, l = {1710}, m = "resolveHlsSegmentUrlForSpeedProbe", n = {"manifestText", "manifestUrl", "headers", "variantRel", "variantAbs", "$this$resolveHlsSegmentUrlForSpeedProbe_u24lambda_u240", "variantCall", "$i$a$-runCatching-ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0"}, v = 1)
    static final class C05741 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        C05741(Continuation<? super C05741> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.resolveHlsSegmentUrlForSpeedProbe(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$runBlockingWithTimeout$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0}, l = {550}, m = "runBlockingWithTimeout", n = {"block", "deferred", "timeoutMs"}, s = {"L$0", "L$1", "J$0"}, v = 1)
    static final class C05751<T> extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C05751(Continuation<? super C05751> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelStreamHealthManager.this.runBlockingWithTimeout(0L, null, this);
        }
    }

    public final void cancelActiveRace(String channelId) {
    }

    public final void cancelAllActiveRaces() {
    }

    public final void scheduleProviderHealthAudit(Context context, String providerId, List<Channel> channels, Map<String, String> providerHeaders) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(channels, "channels");
    }

    private ChannelStreamHealthManager() {
    }

    public final Function0<Long> getElapsedRealtimeProvider$app_release() {
        return elapsedRealtimeProvider;
    }

    public final void setElapsedRealtimeProvider$app_release(Function0<Long> function0) {
        Intrinsics.checkNotNullParameter(function0, "<set-?>");
        elapsedRealtimeProvider = function0;
    }

    public final long currentElapsedRealtimeMs$app_release() {
        return elapsedRealtimeProvider.invoke().longValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final OkHttpClient getProbeClient() {
        return (OkHttpClient) probeClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient probeClient_delegate$lambda$0() {
        return ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newBuilder().connectTimeout(3000L, TimeUnit.MILLISECONDS).readTimeout(PROBE_READ_TIMEOUT_MS, TimeUnit.MILLISECONDS).followRedirects(true).followSslRedirects(true).retryOnConnectionFailure(false).build();
    }

    public final void clearAllForTesting$app_release() {
        healthMap.clear();
        preferredUrlMap.clear();
        Collection<Job> collectionValues = activeChannelProbeJobs.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        for (Job job : collectionValues) {
            Intrinsics.checkNotNull(job);
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        activeChannelProbeJobs.clear();
    }

    /* JADX WARN: Code duplicated, block: B:8:0x000f  */
    private final String buildChannelKey(String providerId, String channelId) {
        if (providerId == null) {
            providerId = "default";
        } else {
            if (StringsKt.isBlank(providerId)) {
                providerId = null;
            }
            if (providerId == null) {
                providerId = "default";
            }
        }
        return providerId + "|" + channelId;
    }

    private final boolean isRecordFresh(StreamHealthRecord record) {
        long jCurrentElapsedRealtimeMs$app_release = currentElapsedRealtimeMs$app_release() - record.getCheckedAtElapsedMs();
        switch (WhenMappings.$EnumSwitchMapping$0[record.getStatus().ordinal()]) {
            case 1:
                return jCurrentElapsedRealtimeMs$app_release <= 900000;
            case 2:
                return jCurrentElapsedRealtimeMs$app_release <= 600000;
            case 3:
                return jCurrentElapsedRealtimeMs$app_release <= DEGRADED_TTL_MS;
            case 4:
                return jCurrentElapsedRealtimeMs$app_release <= 180000;
            case 5:
                return jCurrentElapsedRealtimeMs$app_release <= 5000;
            case 6:
                return false;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    public final StreamHealthRecord getHealthRecord(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        StreamHealthRecord streamHealthRecord = healthMap.get(StringsKt.trim((CharSequence) url).toString());
        if (streamHealthRecord != null && isRecordFresh(streamHealthRecord)) {
            return streamHealthRecord;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x003f  */
    public final int computeHealthScore(StreamHealthRecord record) {
        if (record == null) {
            return 45;
        }
        int i = 8;
        int i2 = 0;
        switch (WhenMappings.$EnumSwitchMapping$0[record.getStatus().ordinal()]) {
            case 1:
                if (record.getLatencyMs() < 0) {
                    i = 0;
                } else if (record.getLatencyMs() < 150) {
                    i = 20;
                } else if (record.getLatencyMs() < 350) {
                    i = 14;
                } else if (record.getLatencyMs() >= 700) {
                    if (record.getLatencyMs() < 1500) {
                        i = 3;
                    } else {
                        i = 0;
                    }
                }
                if (record.getEstimatedKbps() >= 8000) {
                    i2 = 20;
                } else if (record.getEstimatedKbps() >= 4000) {
                    i2 = 14;
                } else if (record.getEstimatedKbps() >= 2000) {
                    i2 = 6;
                } else {
                    int estimatedKbps = record.getEstimatedKbps();
                    if (1 <= estimatedKbps && estimatedKbps < 1500) {
                        i2 = -15;
                    }
                }
                return RangesKt.coerceIn(((i + 60) + i2) - (record.getRebufferPenalty() * 12), 1, 100);
            case 2:
                return 40;
            case 3:
                return RangesKt.coerceIn(30 - (record.getRebufferPenalty() * 8), 5, 35);
            case 4:
                return 0;
            case 5:
            case 6:
                return 45;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x004e  */
    /* JADX WARN: Code duplicated, block: B:24:0x0078  */
    public final void markPlaybackSuccess(Context context, String providerId, Channel channel, String workingUrl) {
        int iIntValue;
        int iIntValue2;
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(workingUrl, "workingUrl");
        String string = StringsKt.trim((CharSequence) workingUrl).toString();
        if (string.length() == 0) {
            return;
        }
        ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap = healthMap;
        StreamHealthRecord streamHealthRecord = concurrentHashMap.get(string);
        ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap2 = concurrentHashMap;
        StreamHealthStatus streamHealthStatus = StreamHealthStatus.HEALTHY;
        if (streamHealthRecord != null) {
            Integer numValueOf = Integer.valueOf(streamHealthRecord.getHttpCode());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                iIntValue = 200;
            }
        } else {
            iIntValue = 200;
        }
        long latencyMs = streamHealthRecord != null ? streamHealthRecord.getLatencyMs() : 0L;
        long jCurrentElapsedRealtimeMs$app_release = currentElapsedRealtimeMs$app_release();
        if (streamHealthRecord != null) {
            Integer numValueOf2 = Integer.valueOf(streamHealthRecord.getEstimatedKbps());
            Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
            if (num != null) {
                iIntValue2 = num.intValue();
            } else {
                iIntValue2 = -1;
            }
        } else {
            iIntValue2 = -1;
        }
        concurrentHashMap2.put(string, new StreamHealthRecord(string, streamHealthStatus, iIntValue, latencyMs, jCurrentElapsedRealtimeMs$app_release, null, iIntValue2, 0, 32, null));
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        preferredUrlMap.put(strBuildChannelKey, string);
        persistPreferredUrl(context, strBuildChannelKey, string);
        Log.d(TAG, "✅ Çalışan kaynak kaydedildi [" + channel.getName() + "]: " + string);
    }

    public static /* synthetic */ void markPlaybackDegraded$default(ChannelStreamHealthManager channelStreamHealthManager, Context context, String str, Channel channel, String str2, String str3, int i, Object obj) {
        if ((i & 16) != 0) {
            str3 = null;
        }
        channelStreamHealthManager.markPlaybackDegraded(context, str, channel, str2, str3);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x005b  */
    /* JADX WARN: Code duplicated, block: B:26:0x007f  */
    public final void markPlaybackDegraded(Context context, String providerId, Channel channel, String degradedUrl, String reason) {
        int iIntValue;
        long jLongValue;
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(degradedUrl, "degradedUrl");
        String string = StringsKt.trim((CharSequence) degradedUrl).toString();
        if (string.length() == 0) {
            return;
        }
        ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap = healthMap;
        StreamHealthRecord streamHealthRecord = concurrentHashMap.get(string);
        int rebufferPenalty = (streamHealthRecord != null ? streamHealthRecord.getRebufferPenalty() : 0) + 1;
        ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap2 = concurrentHashMap;
        StreamHealthStatus streamHealthStatus = StreamHealthStatus.DEGRADED;
        if (streamHealthRecord != null) {
            Integer numValueOf = Integer.valueOf(streamHealthRecord.getHttpCode());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                iIntValue = 200;
            }
        } else {
            iIntValue = 200;
        }
        int i = iIntValue;
        if (streamHealthRecord != null) {
            Long lValueOf = Long.valueOf(streamHealthRecord.getLatencyMs());
            if (lValueOf.longValue() < 0) {
                lValueOf = null;
            }
            if (lValueOf != null) {
                jLongValue = lValueOf.longValue();
            } else {
                jLongValue = -1;
            }
        } else {
            jLongValue = -1;
        }
        concurrentHashMap2.put(string, new StreamHealthRecord(string, streamHealthStatus, i, jLongValue, currentElapsedRealtimeMs$app_release(), reason, streamHealthRecord != null ? streamHealthRecord.getEstimatedKbps() : -1, rebufferPenalty));
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        ConcurrentHashMap<String, String> concurrentHashMap3 = preferredUrlMap;
        String strLoadPersistedPreferredUrl = concurrentHashMap3.get(strBuildChannelKey);
        if (strLoadPersistedPreferredUrl == null) {
            strLoadPersistedPreferredUrl = loadPersistedPreferredUrl(context, strBuildChannelKey);
        }
        if (Intrinsics.areEqual(strLoadPersistedPreferredUrl != null ? StringsKt.trim((CharSequence) strLoadPersistedPreferredUrl).toString() : null, string)) {
            concurrentHashMap3.remove(strBuildChannelKey);
            clearPersistedPreferredUrl(context, strBuildChannelKey);
        }
        Log.w(TAG, "⚠️ Kaynak kararsız (DEGRADED) işaretlendi [" + channel.getName() + "]: " + string + " (ceza=" + rebufferPenalty + ", neden=" + (reason == null ? "stutter" : reason) + ")");
    }

    public static /* synthetic */ void markPlaybackFailure$default(ChannelStreamHealthManager channelStreamHealthManager, Context context, String str, Channel channel, String str2, String str3, int i, Object obj) {
        if ((i & 16) != 0) {
            str3 = null;
        }
        channelStreamHealthManager.markPlaybackFailure(context, str, channel, str2, str3);
    }

    public final void markPlaybackFailure(Context context, String providerId, Channel channel, String failedUrl, String reason) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(failedUrl, "failedUrl");
        String string = StringsKt.trim((CharSequence) failedUrl).toString();
        if (string.length() == 0) {
            return;
        }
        ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap = healthMap;
        StreamHealthRecord streamHealthRecord = concurrentHashMap.get(string);
        concurrentHashMap.put(string, new StreamHealthRecord(string, StreamHealthStatus.UNHEALTHY, -1, -1L, currentElapsedRealtimeMs$app_release(), reason, 0, (streamHealthRecord != null ? streamHealthRecord.getRebufferPenalty() : 0) + 1, 64, null));
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        ConcurrentHashMap<String, String> concurrentHashMap2 = preferredUrlMap;
        String strLoadPersistedPreferredUrl = concurrentHashMap2.get(strBuildChannelKey);
        if (strLoadPersistedPreferredUrl == null) {
            strLoadPersistedPreferredUrl = loadPersistedPreferredUrl(context, strBuildChannelKey);
        }
        if (Intrinsics.areEqual(strLoadPersistedPreferredUrl != null ? StringsKt.trim((CharSequence) strLoadPersistedPreferredUrl).toString() : null, string)) {
            concurrentHashMap2.remove(strBuildChannelKey);
            clearPersistedPreferredUrl(context, strBuildChannelKey);
        }
        Log.w(TAG, "❌ Kaynak başarısız işaretlendi [" + channel.getName() + "]: " + string + " (" + (reason == null ? "playback_error" : reason) + ")");
    }

    public final ChannelStreamSource getPreferredOrBestSource(Context context, String providerId, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        return (ChannelStreamSource) CollectionsKt.firstOrNull((List) getOrderedSourcesForChannel(context, providerId, channel));
    }

    public final ChannelStreamSource getKnownPreferredSource(Context context, String providerId, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        ConcurrentHashMap<String, String> concurrentHashMap = preferredUrlMap;
        String str = concurrentHashMap.get(strBuildChannelKey);
        Object obj = null;
        if (str == null) {
            String strLoadPersistedPreferredUrl = loadPersistedPreferredUrl(context, strBuildChannelKey);
            if (strLoadPersistedPreferredUrl != null) {
                concurrentHashMap.put(strBuildChannelKey, strLoadPersistedPreferredUrl);
                str = strLoadPersistedPreferredUrl;
            } else {
                str = null;
            }
            if (str == null) {
                return null;
            }
        }
        String string = StringsKt.trim((CharSequence) str).toString();
        StreamHealthRecord healthRecord = getHealthRecord(string);
        if (healthRecord != null && (healthRecord.getStatus() == StreamHealthStatus.UNHEALTHY || healthRecord.getStatus() == StreamHealthStatus.DEGRADED)) {
            return null;
        }
        for (Object obj2 : MainActivityKt.allStreamSources(channel)) {
            if (Intrinsics.areEqual(StringsKt.trim((CharSequence) ((ChannelStreamSource) obj2).getUrl()).toString(), string)) {
                obj = obj2;
                break;
            }
        }
        ChannelStreamSource channelStreamSource = (ChannelStreamSource) obj;
        return channelStreamSource == null ? new ChannelStreamSource(string, null, null, null, null, null, 62, null) : channelStreamSource;
    }

    public final ChannelStreamSource getBestAlreadyHealthySource(Context context, String providerId, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        ChannelStreamSource channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) getOrderedSourcesForChannel(context, providerId, channel));
        if (channelStreamSource == null) {
            return null;
        }
        StreamHealthRecord healthRecord = getHealthRecord(channelStreamSource.getUrl());
        if ((healthRecord != null ? healthRecord.getStatus() : null) == StreamHealthStatus.HEALTHY) {
            return channelStreamSource;
        }
        return null;
    }

    public final List<ChannelStreamSource> getOrderedSourcesForChannel(Context context, String providerId, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(channel);
        if (listAllStreamSources.size() <= 1) {
            return listAllStreamSources;
        }
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        ConcurrentHashMap<String, String> concurrentHashMap = preferredUrlMap;
        final String strLoadPersistedPreferredUrl = concurrentHashMap.get(strBuildChannelKey);
        if (strLoadPersistedPreferredUrl == null) {
            strLoadPersistedPreferredUrl = loadPersistedPreferredUrl(context, strBuildChannelKey);
            if (strLoadPersistedPreferredUrl != null) {
                concurrentHashMap.put(strBuildChannelKey, strLoadPersistedPreferredUrl);
            } else {
                strLoadPersistedPreferredUrl = null;
            }
        }
        List listSortedWith = CollectionsKt.sortedWith(CollectionsKt.withIndex(listAllStreamSources), new Comparator() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ChannelStreamHealthManager.getOrderedSourcesForChannel$lambda$1(strLoadPersistedPreferredUrl, (IndexedValue) obj, (IndexedValue) obj2);
            }
        });
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
        Iterator it = listSortedWith.iterator();
        while (it.hasNext()) {
            arrayList.add((ChannelStreamSource) ((IndexedValue) it.next()).getValue());
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int getOrderedSourcesForChannel$lambda$1(String str, IndexedValue indexedValue, IndexedValue indexedValue2) {
        StreamHealthStatus status;
        StreamHealthStatus status2;
        String string = StringsKt.trim((CharSequence) ((ChannelStreamSource) indexedValue.getValue()).getUrl()).toString();
        String string2 = StringsKt.trim((CharSequence) ((ChannelStreamSource) indexedValue2.getValue()).getUrl()).toString();
        ChannelStreamHealthManager channelStreamHealthManager = INSTANCE;
        StreamHealthRecord healthRecord = channelStreamHealthManager.getHealthRecord(string);
        StreamHealthRecord healthRecord2 = channelStreamHealthManager.getHealthRecord(string2);
        if (healthRecord == null || (status = healthRecord.getStatus()) == null) {
            status = StreamHealthStatus.UNKNOWN;
        }
        if (healthRecord2 == null || (status2 = healthRecord2.getStatus()) == null) {
            status2 = StreamHealthStatus.UNKNOWN;
        }
        boolean z = false;
        boolean z2 = (str == null || !Intrinsics.areEqual(string, str) || status == StreamHealthStatus.UNHEALTHY || status == StreamHealthStatus.DEGRADED) ? false : true;
        if (str != null && Intrinsics.areEqual(string2, str) && status2 != StreamHealthStatus.UNHEALTHY && status2 != StreamHealthStatus.DEGRADED) {
            z = true;
        }
        if (z2 != z) {
            return z2 ? -1 : 1;
        }
        int iStatusRank = channelStreamHealthManager.statusRank(status);
        int iStatusRank2 = channelStreamHealthManager.statusRank(status2);
        if (iStatusRank != iStatusRank2) {
            return Intrinsics.compare(iStatusRank, iStatusRank2);
        }
        int iComputeHealthScore = channelStreamHealthManager.computeHealthScore(healthRecord);
        int iComputeHealthScore2 = channelStreamHealthManager.computeHealthScore(healthRecord2);
        if (iComputeHealthScore != iComputeHealthScore2) {
            return Intrinsics.compare(iComputeHealthScore2, iComputeHealthScore);
        }
        return Intrinsics.compare(indexedValue.getIndex(), indexedValue2.getIndex());
    }

    private final int statusRank(StreamHealthStatus status) {
        switch (WhenMappings.$EnumSwitchMapping$0[status.ordinal()]) {
            case 1:
                return 0;
            case 2:
                return 2;
            case 3:
                return 3;
            case 4:
                return 4;
            case 5:
            case 6:
                return 1;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0049 A[RETURN] */
    public final int getOriginalSourceIndex(Channel channel, String url) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        String str = url;
        if (str != null && !StringsKt.isBlank(str)) {
            String string = StringsKt.trim((CharSequence) str).toString();
            Iterator<ChannelStreamSource> it = MainActivityKt.allStreamSources(channel).iterator();
            int i = 0;
            while (it.hasNext()) {
                if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) it.next().getUrl()).toString(), string)) {
                    i++;
                } else if (i >= 0) {
                    return i;
                }
            }
            i = -1;
            if (i >= 0) {
                return i;
            }
        }
        return 0;
    }

    public final String getSourceDisplayLabel(Channel channel, ChannelStreamSource source, int originalIndex) {
        String str;
        String string;
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(source, "source");
        String label = source.getLabel();
        String str2 = null;
        if (label != null && (string = StringsKt.trim((CharSequence) label).toString()) != null && string.length() > 0) {
            str2 = string;
        }
        if (originalIndex == 0) {
            str = "Ana Kaynak (1)";
        } else {
            str = "Yedek Kaynak " + (originalIndex + 1);
        }
        if (str2 == null) {
            return str;
        }
        return str + " • " + str2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void scheduleProviderHealthAudit$default(ChannelStreamHealthManager channelStreamHealthManager, Context context, String str, List list, Map map, int i, Object obj) {
        if ((i & 8) != 0) {
            map = null;
        }
        channelStreamHealthManager.scheduleProviderHealthAudit(context, str, list, map);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object auditSingleChannel(Context context, String str, Channel channel, Map<String, String> map, Continuation<? super Unit> continuation) {
        return Unit.INSTANCE;
    }

    public final String extractHost(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) url).toString();
        if (string.length() == 0) {
            return "";
        }
        String str = null;
        try {
            String host = new URI(string).getHost();
            if (host != null) {
                String lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                str = lowerCase;
            }
            return str == null ? "" : str;
        } catch (Exception unused) {
            String lowerCase2 = StringsKt.substringBefore$default(StringsKt.substringBefore$default(StringsKt.substringAfter(string, "://", ""), "/", (String) null, 2, (Object) null), ":", (String) null, 2, (Object) null).toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            return lowerCase2;
        }
    }

    public final boolean sharesSingleSessionIdentity(String urlA, String urlB) {
        String str;
        Intrinsics.checkNotNullParameter(urlA, "urlA");
        Intrinsics.checkNotNullParameter(urlB, "urlB");
        String string = StringsKt.trim((CharSequence) urlA).toString();
        String string2 = StringsKt.trim((CharSequence) urlB).toString();
        if (string.length() == 0 || string2.length() == 0) {
            return false;
        }
        String strExtractHost = extractHost(string);
        String strExtractHost2 = extractHost(string2);
        if (strExtractHost.length() == 0 || strExtractHost2.length() == 0 || !Intrinsics.areEqual(strExtractHost, strExtractHost2)) {
            return false;
        }
        if (PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(string) && PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(string2)) {
            String strExtractQueryParam = extractQueryParam(string, "mac");
            String strExtractQueryParam2 = extractQueryParam(string2, "mac");
            String str2 = strExtractQueryParam;
            if (str2 == null || StringsKt.isBlank(str2) || (str = strExtractQueryParam2) == null || StringsKt.isBlank(str)) {
                return true;
            }
            return StringsKt.equals(strExtractQueryParam, strExtractQueryParam2, true);
        }
        if (PlayerFragmentSetupKt.isXtreamLiveUrl(string) && PlayerFragmentSetupKt.isXtreamLiveUrl(string2)) {
            String strExtractXtreamCredentialKey = extractXtreamCredentialKey(string);
            String strExtractXtreamCredentialKey2 = extractXtreamCredentialKey(string2);
            if (strExtractXtreamCredentialKey != null && strExtractXtreamCredentialKey2 != null) {
                return StringsKt.equals(strExtractXtreamCredentialKey, strExtractXtreamCredentialKey2, true);
            }
        }
        return false;
    }

    private final String extractQueryParam(String url, String key) {
        String strSubstring;
        Object objM11376constructorimpl;
        String strSubstringBefore$default = StringsKt.substringBefore$default(StringsKt.substringAfter(url, '?', ""), '#', (String) null, 2, (Object) null);
        if (strSubstringBefore$default.length() == 0) {
            return null;
        }
        for (String str : StringsKt.split$default((CharSequence) strSubstringBefore$default, new char[]{Typography.amp}, false, 0, 6, (Object) null)) {
            int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str, '=', 0, false, 6, (Object) null);
            if (iIndexOf$default >= 0) {
                strSubstring = str.substring(0, iIndexOf$default);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            } else {
                strSubstring = str;
            }
            if (StringsKt.equals(strSubstring, key, true) && iIndexOf$default >= 0) {
                String strSubstring2 = str.substring(iIndexOf$default + 1);
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                try {
                    Result.Companion companion = Result.INSTANCE;
                    ChannelStreamHealthManager channelStreamHealthManager = this;
                    objM11376constructorimpl = Result.m11376constructorimpl(URLDecoder.decode(strSubstring2, "UTF-8"));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Object obj = strSubstring2;
                if (!Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = objM11376constructorimpl;
                }
                Intrinsics.checkNotNullExpressionValue(obj, "getOrDefault(...)");
                return StringsKt.trim((CharSequence) obj).toString();
            }
        }
        return null;
    }

    private final String extractXtreamCredentialKey(String url) {
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) lowerCase, "/live/", 0, false, 6, (Object) null);
        if (iIndexOf$default < 0) {
            return null;
        }
        String strSubstring = url.substring(iIndexOf$default + 6);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringBefore$default(strSubstring, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null), '/'), new char[]{'/'}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit$default) {
            if (!StringsKt.isBlank((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.size() < 2) {
            return null;
        }
        return arrayList2.get(0) + "/" + arrayList2.get(1);
    }

    public final boolean isHtmlResponsePayload$app_release(String contentType, String bodySnippet) {
        String lowerCase;
        Intrinsics.checkNotNullParameter(bodySnippet, "bodySnippet");
        String strTrimStart = StringsKt.trimStart(bodySnippet, 65279, ' ', '\t', '\r', '\n');
        String str = strTrimStart;
        if (StringsKt.contains((CharSequence) str, (CharSequence) "#EXTM3U", true) || StringsKt.contains((CharSequence) str, (CharSequence) "#EXT-X-", true) || StringsKt.startsWith(strTrimStart, "<MPD", true) || (StringsKt.startsWith(strTrimStart, "<?xml", true) && StringsKt.contains((CharSequence) str, (CharSequence) "<MPD", true))) {
            return false;
        }
        if (contentType != null) {
            lowerCase = contentType.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str2 = lowerCase;
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) NanoHTTPD.MIME_HTML, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "application/xhtml", false, 2, (Object) null) || StringsKt.startsWith(strTrimStart, "<!doctype html", true) || StringsKt.startsWith(strTrimStart, "<html", true) || StringsKt.startsWith(strTrimStart, "<head", true) || StringsKt.startsWith(strTrimStart, "<body", true) || StringsKt.startsWith(strTrimStart, "<script", true) || (StringsKt.startsWith$default(strTrimStart, "<!--", false, 2, (Object) null) && StringsKt.contains((CharSequence) str, (CharSequence) "<html", true));
    }

    public final boolean looksLikeWebPageOrIframeUrl$app_release(String url) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) url).toString();
        if (string.length() == 0 || ((!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) || KoolResolverKt.isMediaHubMxUrl(string) || PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(string) || PlayerFragmentSetupKt.isXtreamLiveUrl(string))) {
            return false;
        }
        String lowerCase = string.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains((CharSequence) str, (CharSequence) ".m3u8", true) || StringsKt.contains((CharSequence) str, (CharSequence) ".mpd", true) || StringsKt.contains((CharSequence) str, (CharSequence) ".mp4", true) || StringsKt.contains((CharSequence) str, (CharSequence) ".mkv", true) || StringsKt.contains((CharSequence) str, (CharSequence) "extension=m3u8", true) || StringsKt.contains((CharSequence) str, (CharSequence) "extension=ts", true) || StringsKt.contains((CharSequence) str, (CharSequence) "master.txt", true) || StringsKt.contains((CharSequence) str, (CharSequence) "playlist.txt", true) || new Regex("\\.ts(?:[?#]|$)").containsMatchIn(str)) {
            return false;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            ChannelStreamHealthManager channelStreamHealthManager = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(IframeResolverPipeline.INSTANCE.canHandleNative(string)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        if (((Boolean) objM11376constructorimpl).booleanValue()) {
            return true;
        }
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "canli-yayin", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "canliyayin", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "canli-izle", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/canli", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/live-tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "?embed=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/iframe", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "iframe.php", false, 2, (Object) null) || new Regex("\\.(?:html|htm)(?:[?#]|$)").containsMatchIn(str);
    }

    public final boolean needsDeepResolveBudget$app_release(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return KoolResolverKt.isMediaHubMxUrl(url) || looksLikeWebPageOrIframeUrl$app_release(url);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final <T> Object runBlockingWithTimeout(long j, Function0<? extends T> function0, Continuation<? super T> continuation) throws Throwable {
        C05751 c05751;
        Deferred deferred;
        if (continuation instanceof C05751) {
            c05751 = (C05751) continuation;
            if ((c05751.label & Integer.MIN_VALUE) != 0) {
                c05751.label -= Integer.MIN_VALUE;
            } else {
                c05751 = new C05751(continuation);
            }
        } else {
            c05751 = new C05751(continuation);
        }
        Object obj = c05751.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c05751.label;
        if (i != 0) {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j2 = c05751.J$0;
            deferred = (Deferred) c05751.L$1;
            try {
                ResultKt.throwOnFailure(obj);
                Job.DefaultImpls.cancel$default((Job) deferred, (CancellationException) null, 1, (Object) null);
                return obj;
            } catch (Throwable th) {
                th = th;
                Job.DefaultImpls.cancel$default((Job) deferred, (CancellationException) null, 1, (Object) null);
                throw th;
            }
        }
        ResultKt.throwOnFailure(obj);
        Deferred deferredAsync$default = BuildersKt__Builders_commonKt.async$default(scope, Dispatchers.getIO(), null, new ChannelStreamHealthManager$runBlockingWithTimeout$deferred$1(function0, null), 2, null);
        try {
            C05762 c05762 = new C05762(deferredAsync$default, null);
            c05751.L$0 = SpillingKt.nullOutSpilledVariable(function0);
            c05751.L$1 = deferredAsync$default;
            c05751.J$0 = j;
            c05751.label = 1;
            Object objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(j, c05762, c05751);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
            deferred = deferredAsync$default;
            obj = objWithTimeoutOrNull;
            Job.DefaultImpls.cancel$default((Job) deferred, (CancellationException) null, 1, (Object) null);
            return obj;
        } catch (Throwable th2) {
            th = th2;
            deferred = deferredAsync$default;
            Job.DefaultImpls.cancel$default((Job) deferred, (CancellationException) null, 1, (Object) null);
            throw th;
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$runBlockingWithTimeout$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\b\n\u0002\b\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u0001H\u0001\"\u0004\b\u0000\u0010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "T", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$runBlockingWithTimeout$2", f = "ChannelStreamHealthManager.kt", i = {}, l = {550}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05762<T> extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super T>, Object> {
        final /* synthetic */ Deferred<T> $deferred;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C05762(Deferred<? extends T> deferred, Continuation<? super C05762> continuation) {
            super(2, continuation);
            this.$deferred = deferred;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05762(this.$deferred, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super T> continuation) {
            return ((C05762) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return obj;
            }
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            Object objAwait = this.$deferred.await(this);
            return objAwait == coroutine_suspended ? coroutine_suspended : objAwait;
        }
    }

    public static /* synthetic */ void storeProbeResult$app_release$default(ChannelStreamHealthManager channelStreamHealthManager, String str, StreamHealthRecord streamHealthRecord, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        channelStreamHealthManager.storeProbeResult$app_release(str, streamHealthRecord, z);
    }

    public final void storeProbeResult$app_release(String cleanUrl, StreamHealthRecord record, boolean forceRefresh) {
        Intrinsics.checkNotNullParameter(cleanUrl, "cleanUrl");
        Intrinsics.checkNotNullParameter(record, "record");
        if (cleanUrl.length() == 0) {
            return;
        }
        if (record.getStatus() == StreamHealthStatus.UNKNOWN) {
            ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap = healthMap;
            StreamHealthRecord streamHealthRecord = concurrentHashMap.get(cleanUrl);
            if ((streamHealthRecord != null ? streamHealthRecord.getStatus() : null) == StreamHealthStatus.PROBING) {
                concurrentHashMap.remove(cleanUrl);
                return;
            }
            return;
        }
        StreamHealthRecord healthRecord = getHealthRecord(cleanUrl);
        if (!forceRefresh && healthRecord != null && healthRecord.getStatus() == StreamHealthStatus.DEGRADED) {
            ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap2 = healthMap;
            Integer numValueOf = Integer.valueOf(record.getHttpCode());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            int iIntValue = numValueOf != null ? numValueOf.intValue() : healthRecord.getHttpCode();
            Long lValueOf = Long.valueOf(record.getLatencyMs());
            if (lValueOf.longValue() < 0) {
                lValueOf = null;
            }
            long jLongValue = lValueOf != null ? lValueOf.longValue() : healthRecord.getLatencyMs();
            Integer numValueOf2 = Integer.valueOf(record.getEstimatedKbps());
            Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
            concurrentHashMap2.put(cleanUrl, StreamHealthRecord.copy$default(healthRecord, null, null, iIntValue, jLongValue, 0L, null, num != null ? num.intValue() : healthRecord.getEstimatedKbps(), 0, WebRequestError.ERROR_BAD_HSTS_CERT, null));
            return;
        }
        healthMap.put(cleanUrl, record);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object resolveFastestSourcePreFlight$default(ChannelStreamHealthManager channelStreamHealthManager, Channel channel, Map map, long j, String str, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = null;
        }
        if ((i & 4) != 0) {
            j = 450;
        }
        if ((i & 8) != 0) {
            str = null;
        }
        return channelStreamHealthManager.resolveFastestSourcePreFlight(channel, map, j, str, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$resolveFastestSourcePreFlight$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ChannelStreamSource;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$resolveFastestSourcePreFlight$2", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0}, l = {626}, m = "invokeSuspend", n = {"$this$coroutineScope", "sources", "winnerDeferred", "remainingProbes", "raceParentJob"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4"}, v = 1)
    static final class C05732 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ChannelStreamSource>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ Map<String, String> $providerHeaders;
        final /* synthetic */ String $providerId;
        final /* synthetic */ long $timeoutMs;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05732(Channel channel, long j, Map<String, String> map, String str, Continuation<? super C05732> continuation) {
            super(2, continuation);
            this.$channel = channel;
            this.$timeoutMs = j;
            this.$providerHeaders = map;
            this.$providerId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05732 c05732 = new C05732(this.$channel, this.$timeoutMs, this.$providerHeaders, this.$providerId, continuation);
            c05732.L$0 = obj;
            return c05732;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ChannelStreamSource> continuation) {
            return ((C05732) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            List<ChannelStreamSource> listAllStreamSources;
            Object objWithTimeoutOrNull;
            CompletableJob completableJob;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            Object obj2 = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                listAllStreamSources = MainActivityKt.allStreamSources(this.$channel);
                if (listAllStreamSources.size() <= 1) {
                    ChannelStreamSource channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) listAllStreamSources);
                    return channelStreamSource == null ? new ChannelStreamSource(this.$channel.getUrl(), null, null, null, null, null, 62, null) : channelStreamSource;
                }
                CompletableDeferred completableDeferredCompletableDeferred$default = CompletableDeferredKt.CompletableDeferred$default(null, 1, null);
                AtomicInteger atomicInteger = new AtomicInteger(listAllStreamSources.size());
                CompletableJob completableJobJob$default = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
                Channel channel = this.$channel;
                Map<String, String> map = this.$providerHeaders;
                String str = this.$providerId;
                Iterator<T> it = listAllStreamSources.iterator();
                while (it.hasNext()) {
                    AtomicInteger atomicInteger2 = atomicInteger;
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getIO().plus(completableJobJob$default), null, new ChannelStreamHealthManager$resolveFastestSourcePreFlight$2$1$1((ChannelStreamSource) it.next(), channel, map, str, completableDeferredCompletableDeferred$default, completableJobJob$default, atomicInteger2, null), 2, null);
                    atomicInteger = atomicInteger2;
                }
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = listAllStreamSources;
                this.L$2 = SpillingKt.nullOutSpilledVariable(completableDeferredCompletableDeferred$default);
                this.L$3 = SpillingKt.nullOutSpilledVariable(atomicInteger);
                this.L$4 = completableJobJob$default;
                this.label = 1;
                objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(this.$timeoutMs, new ChannelStreamHealthManager$resolveFastestSourcePreFlight$2$winner$1(completableDeferredCompletableDeferred$default, null), this);
                if (objWithTimeoutOrNull == coroutine_suspended) {
                    return coroutine_suspended;
                }
                completableJob = completableJobJob$default;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                completableJob = (CompletableJob) this.L$4;
                List<ChannelStreamSource> list = (List) this.L$1;
                ResultKt.throwOnFailure(obj);
                listAllStreamSources = list;
                objWithTimeoutOrNull = obj;
            }
            ChannelStreamSource channelStreamSource2 = (ChannelStreamSource) objWithTimeoutOrNull;
            Job.DefaultImpls.cancel$default((Job) completableJob, (CancellationException) null, 1, (Object) null);
            if (channelStreamSource2 != null) {
                return channelStreamSource2;
            }
            for (Object obj3 : listAllStreamSources) {
                StreamHealthRecord healthRecord = ChannelStreamHealthManager.INSTANCE.getHealthRecord(((ChannelStreamSource) obj3).getUrl());
                StreamHealthStatus status = healthRecord != null ? healthRecord.getStatus() : null;
                if (status != StreamHealthStatus.UNHEALTHY && status != StreamHealthStatus.DEGRADED) {
                    obj2 = obj3;
                    break;
                }
            }
            ChannelStreamSource channelStreamSource3 = (ChannelStreamSource) obj2;
            return channelStreamSource3 == null ? (ChannelStreamSource) CollectionsKt.first((List) listAllStreamSources) : channelStreamSource3;
        }
    }

    public final Object resolveFastestSourcePreFlight(Channel channel, Map<String, String> map, long j, String str, Continuation<? super ChannelStreamSource> continuation) {
        return CoroutineScopeKt.coroutineScope(new C05732(channel, j, map, str, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object findFirstHealthyBackupSource$default(ChannelStreamHealthManager channelStreamHealthManager, Channel channel, Set set, Map map, String str, boolean z, long j, String str2, boolean z2, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        if ((i & 8) != 0) {
            str = null;
        }
        if ((i & 16) != 0) {
            z = true;
        }
        if ((i & 32) != 0) {
            j = 2800;
        }
        if ((i & 64) != 0) {
            str2 = null;
        }
        if ((i & 128) != 0) {
            z2 = true;
        }
        return channelStreamHealthManager.findFirstHealthyBackupSource(channel, set, map, str, z, j, str2, z2, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$findFirstHealthyBackupSource$2, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ChannelStreamSource;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$findFirstHealthyBackupSource$2", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {729}, m = "invokeSuspend", n = {"$this$coroutineScope", "allSources", "cleanActive", "nonActiveSources", "pool", "candidates", "instantCachedWinner", "winnerDeferred", "remainingProbes", "raceParentJob", "effectiveTimeoutMs"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "J$0"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ChannelStreamSource>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ boolean $allowDeepResolve;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ boolean $measureSegmentSpeed;
        final /* synthetic */ Map<String, String> $providerHeaders;
        final /* synthetic */ String $providerId;
        final /* synthetic */ long $timeoutMs;
        final /* synthetic */ Set<String> $triedUrls;
        long J$0;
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
        AnonymousClass2(Channel channel, String str, boolean z, long j, Set<String> set, Map<String, String> map, boolean z2, String str2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$channel = channel;
            this.$activeUrl = str;
            this.$allowDeepResolve = z;
            this.$timeoutMs = j;
            this.$triedUrls = set;
            this.$providerHeaders = map;
            this.$measureSegmentSpeed = z2;
            this.$providerId = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$channel, this.$activeUrl, this.$allowDeepResolve, this.$timeoutMs, this.$triedUrls, this.$providerHeaders, this.$measureSegmentSpeed, this.$providerId, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ChannelStreamSource> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            List list;
            Object next;
            long jMax;
            Object objWithTimeoutOrNull;
            CompletableJob completableJob;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            int i2 = 1;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(this.$channel);
                if (listAllStreamSources.size() <= 1) {
                    return null;
                }
                String str = this.$activeUrl;
                String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
                if (string == null) {
                    string = "";
                }
                String str2 = string;
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : listAllStreamSources) {
                    if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) ((ChannelStreamSource) obj2).getUrl()).toString(), str2)) {
                        arrayList.add(obj2);
                    }
                }
                ArrayList arrayList2 = arrayList;
                ArrayList arrayList3 = arrayList2;
                if (arrayList3.isEmpty()) {
                    arrayList3 = listAllStreamSources;
                }
                List list2 = arrayList3;
                Set<String> set = this.$triedUrls;
                ArrayList arrayList4 = new ArrayList();
                for (Object obj3 : list2) {
                    if (!set.contains(StringsKt.trim((CharSequence) ((ChannelStreamSource) obj3).getUrl()).toString())) {
                        arrayList4.add(obj3);
                    }
                }
                ArrayList arrayList5 = arrayList4;
                if (arrayList5.isEmpty()) {
                    Log.w(ChannelStreamHealthManager.TAG, "🔄 [" + this.$channel.getName() + "] Tüm yedek kaynaklar denendi. Döngü başa sarılıyor.");
                    list = list2;
                } else {
                    list = arrayList5;
                }
                List<ChannelStreamSource> list3 = list;
                ArrayList arrayList6 = new ArrayList();
                for (ChannelStreamSource channelStreamSource : list3) {
                    StreamHealthRecord healthRecord = ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl());
                    Pair pair = (healthRecord == null || healthRecord.getStatus() != StreamHealthStatus.HEALTHY || ChannelStreamHealthManager.INSTANCE.computeHealthScore(healthRecord) < 60) ? null : TuplesKt.to(channelStreamSource, Boxing.boxInt(ChannelStreamHealthManager.INSTANCE.computeHealthScore(healthRecord)));
                    if (pair != null) {
                        arrayList6.add(pair);
                    }
                }
                Iterator it = arrayList6.iterator();
                if (it.hasNext()) {
                    next = it.next();
                    if (it.hasNext()) {
                        int iIntValue = ((Number) ((Pair) next).getSecond()).intValue();
                        do {
                            Object next2 = it.next();
                            int iIntValue2 = ((Number) ((Pair) next2).getSecond()).intValue();
                            if (iIntValue < iIntValue2) {
                                next = next2;
                                iIntValue = iIntValue2;
                            }
                        } while (it.hasNext());
                    }
                } else {
                    next = null;
                }
                Pair pair2 = (Pair) next;
                ChannelStreamSource channelStreamSource2 = pair2 != null ? (ChannelStreamSource) pair2.getFirst() : null;
                if (channelStreamSource2 != null) {
                    int iComputeHealthScore = ChannelStreamHealthManager.INSTANCE.computeHealthScore(ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource2.getUrl()));
                    Log.i(ChannelStreamHealthManager.TAG, "⚡ [" + this.$channel.getName() + "] Önceden doğrulanmış yedek kaynak anında seçildi (skor=" + iComputeHealthScore + "): " + channelStreamSource2.getUrl());
                    return channelStreamSource2;
                }
                if (!this.$allowDeepResolve || ((list3 instanceof Collection) && list3.isEmpty())) {
                    jMax = this.$timeoutMs;
                    break;
                }
                Iterator it2 = list3.iterator();
                while (true) {
                    if (it2.hasNext()) {
                        if (ChannelStreamHealthManager.INSTANCE.needsDeepResolveBudget$app_release(((ChannelStreamSource) it2.next()).getUrl())) {
                            jMax = Math.max(this.$timeoutMs, ChannelStreamHealthManager.DEEP_FAILOVER_TIMEOUT_MS);
                            break;
                        }
                    } else {
                        jMax = this.$timeoutMs;
                        break;
                    }
                }
                CompletableDeferred completableDeferredCompletableDeferred$default = CompletableDeferredKt.CompletableDeferred$default(null, 1, null);
                AtomicInteger atomicInteger = new AtomicInteger(list.size());
                CompletableJob completableJobJob$default = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
                Channel channel = this.$channel;
                Map<String, String> map = this.$providerHeaders;
                boolean z = this.$measureSegmentSpeed;
                String str3 = this.$providerId;
                boolean z2 = this.$allowDeepResolve;
                Iterator it3 = list3.iterator();
                while (it3.hasNext()) {
                    boolean z3 = z2;
                    Channel channel2 = channel;
                    Map<String, String> map2 = map;
                    AtomicInteger atomicInteger2 = atomicInteger;
                    boolean z4 = z;
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getIO().plus(completableJobJob$default), null, new ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1((ChannelStreamSource) it3.next(), channel2, map2, z4, str3, z3, completableDeferredCompletableDeferred$default, completableJobJob$default, atomicInteger2, null), 2, null);
                    completableJobJob$default = completableJobJob$default;
                    jMax = jMax;
                    completableDeferredCompletableDeferred$default = completableDeferredCompletableDeferred$default;
                    str2 = str2;
                    channel = channel2;
                    map = map2;
                    z = z4;
                    z2 = z3;
                    atomicInteger = atomicInteger2;
                    listAllStreamSources = listAllStreamSources;
                }
                AtomicInteger atomicInteger3 = atomicInteger;
                List<ChannelStreamSource> list4 = listAllStreamSources;
                CompletableDeferred completableDeferred = completableDeferredCompletableDeferred$default;
                CompletableJob completableJob2 = completableJobJob$default;
                long j = jMax;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(list4);
                this.L$2 = SpillingKt.nullOutSpilledVariable(str2);
                this.L$3 = SpillingKt.nullOutSpilledVariable(arrayList2);
                this.L$4 = SpillingKt.nullOutSpilledVariable(list2);
                this.L$5 = SpillingKt.nullOutSpilledVariable(list);
                this.L$6 = SpillingKt.nullOutSpilledVariable(channelStreamSource2);
                this.L$7 = SpillingKt.nullOutSpilledVariable(completableDeferred);
                this.L$8 = SpillingKt.nullOutSpilledVariable(atomicInteger3);
                this.L$9 = completableJob2;
                this.J$0 = j;
                i2 = 1;
                this.label = 1;
                objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(j, new ChannelStreamHealthManager$findFirstHealthyBackupSource$2$winner$1(completableDeferred, null), this);
                if (objWithTimeoutOrNull == coroutine_suspended) {
                    return coroutine_suspended;
                }
                completableJob = completableJob2;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                completableJob = (CompletableJob) this.L$9;
                ResultKt.throwOnFailure(obj);
                objWithTimeoutOrNull = obj;
            }
            ChannelStreamSource channelStreamSource3 = (ChannelStreamSource) objWithTimeoutOrNull;
            Job.DefaultImpls.cancel$default((Job) completableJob, (CancellationException) null, i2, (Object) null);
            return channelStreamSource3;
        }
    }

    public final Object findFirstHealthyBackupSource(Channel channel, Set<String> set, Map<String, String> map, String str, boolean z, long j, String str2, boolean z2, Continuation<? super ChannelStreamSource> continuation) {
        return CoroutineScopeKt.coroutineScope(new AnonymousClass2(channel, str, z2, j, set, map, z, str2, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Job probeBackupSourcesPostTune$default(ChannelStreamHealthManager channelStreamHealthManager, Context context, String str, Channel channel, String str2, Map map, boolean z, boolean z2, Function1 function1, int i, Object obj) {
        if ((i & 16) != 0) {
            map = null;
        }
        if ((i & 32) != 0) {
            z = true;
        }
        if ((i & 64) != 0) {
            z2 = false;
        }
        if ((i & 128) != 0) {
            function1 = null;
        }
        return channelStreamHealthManager.probeBackupSourcesPostTune(context, str, channel, str2, map, z, z2, function1);
    }

    public final Job probeBackupSourcesPostTune(Context context, String providerId, Channel channel, String activeUrl, Map<String, String> providerHeaders, boolean measureSegmentSpeed, boolean forceRefresh, Function1<? super List<StreamHealthRecord>, Unit> onComplete) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(activeUrl, "activeUrl");
        List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(channel);
        if (listAllStreamSources.size() <= 1) {
            return null;
        }
        String string = StringsKt.trim((CharSequence) activeUrl).toString();
        ArrayList arrayList = new ArrayList();
        for (Object obj : listAllStreamSources) {
            String string2 = StringsKt.trim((CharSequence) ((ChannelStreamSource) obj).getUrl()).toString();
            if (string2.length() > 0 && !Intrinsics.areEqual(string2, string) && !INSTANCE.sharesSingleSessionIdentity(string, string2)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            Log.d(TAG, "🛡️ [" + channel.getName() + "] Yedek kaynaklar aktif oturumla aynı kimliği paylaşıyor, post-tune probe atlandı.");
            return null;
        }
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        ConcurrentHashMap<String, Job> concurrentHashMap = activeChannelProbeJobs;
        Job job = concurrentHashMap.get(strBuildChannelKey);
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(scope, null, null, new ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1(arrayList2, forceRefresh, measureSegmentSpeed, channel, providerHeaders, providerId, strBuildChannelKey, context != null ? context.getApplicationContext() : null, onComplete, null), 3, null);
        concurrentHashMap.put(strBuildChannelKey, jobLaunch$default);
        return jobLaunch$default;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void probeAllSourcesForChannelAsync$default(ChannelStreamHealthManager channelStreamHealthManager, Context context, String str, Channel channel, Map map, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 8) != 0) {
            map = null;
        }
        if ((i & 16) != 0) {
            z = false;
        }
        if ((i & 32) != 0) {
            function1 = null;
        }
        channelStreamHealthManager.probeAllSourcesForChannelAsync(context, str, channel, map, z, function1);
    }

    public final void probeAllSourcesForChannelAsync(Context context, String providerId, Channel channel, Map<String, String> providerHeaders, boolean forceRefresh, Function1<? super List<StreamHealthRecord>, Unit> onComplete) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(channel);
        if (listAllStreamSources.isEmpty()) {
            return;
        }
        String strBuildChannelKey = buildChannelKey(providerId, channel.getId());
        ConcurrentHashMap<String, Job> concurrentHashMap = activeChannelProbeJobs;
        Job job = concurrentHashMap.get(strBuildChannelKey);
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        concurrentHashMap.put(strBuildChannelKey, BuildersKt__Builders_commonKt.launch$default(scope, null, null, new ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1(listAllStreamSources, channel, providerHeaders, forceRefresh, providerId, strBuildChannelKey, context != null ? context.getApplicationContext() : null, onComplete, null), 3, null));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object preWarmSourceForSeamlessSwitch$default(ChannelStreamHealthManager channelStreamHealthManager, ChannelStreamSource channelStreamSource, Channel channel, Map map, long j, String str, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        if ((i & 8) != 0) {
            j = 1800;
        }
        if ((i & 16) != 0) {
            str = null;
        }
        return channelStreamHealthManager.preWarmSourceForSeamlessSwitch(channelStreamSource, channel, map, j, str, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2", f = "ChannelStreamHealthManager.kt", i = {0}, l = {901}, m = "invokeSuspend", n = {"startMs"}, s = {"J$0"}, v = 1)
    static final class C05692 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ Map<String, String> $providerHeaders;
        final /* synthetic */ String $providerId;
        final /* synthetic */ ChannelStreamSource $source;
        final /* synthetic */ long $timeoutMs;
        long J$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05692(long j, ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, String str, Continuation<? super C05692> continuation) {
            super(2, continuation);
            this.$timeoutMs = j;
            this.$source = channelStreamSource;
            this.$channel = channel;
            this.$providerHeaders = map;
            this.$providerId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05692(this.$timeoutMs, this.$source, this.$channel, this.$providerHeaders, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C05692) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objWithTimeoutOrNull;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                long jCurrentElapsedRealtimeMs$app_release = ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release();
                this.J$0 = jCurrentElapsedRealtimeMs$app_release;
                this.label = 1;
                objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(this.$timeoutMs, new AnonymousClass1(this.$source, this.$channel, this.$providerHeaders, this.$providerId, this.$timeoutMs, jCurrentElapsedRealtimeMs$app_release, null), this);
                if (objWithTimeoutOrNull == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                objWithTimeoutOrNull = obj;
            }
            Boolean bool = (Boolean) objWithTimeoutOrNull;
            return Boxing.boxBoolean(bool != null ? bool.booleanValue() : false);
        }

        /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {954, 1008}, m = "invokeSuspend", n = {"$this$withTimeoutOrNull", "cleanUrl", "baseHeaders", "effectiveUrl", "headers", "manifestCall", "cachedManifestUrl", "cachedManifestBytes", "cachedManifestCt", "segmentTargetUrl", "variantUrlToRefresh", "variantBytesToRefresh", "variantCtToRefresh", "isHlsLike", "$this$withTimeoutOrNull", "cleanUrl", "baseHeaders", "effectiveUrl", "headers", "manifestCall", "cachedManifestUrl", "cachedManifestBytes", "cachedManifestCt", "segmentTargetUrl", "variantUrlToRefresh", "variantBytesToRefresh", "variantCtToRefresh", "segUrl", "segCall", "$this$invokeSuspend_u24lambda_u240", "isHlsLike", "manifestOk", "remaining", "$i$a$-runCatching-ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "I$0", "Z$0", "J$0", "I$1"}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
            final /* synthetic */ Channel $channel;
            final /* synthetic */ Map<String, String> $providerHeaders;
            final /* synthetic */ String $providerId;
            final /* synthetic */ ChannelStreamSource $source;
            final /* synthetic */ long $startMs;
            final /* synthetic */ long $timeoutMs;
            int I$0;
            int I$1;
            long J$0;
            private /* synthetic */ Object L$0;
            Object L$1;
            Object L$10;
            Object L$11;
            Object L$12;
            Object L$13;
            Object L$14;
            Object L$15;
            Object L$2;
            Object L$3;
            Object L$4;
            Object L$5;
            Object L$6;
            Object L$7;
            Object L$8;
            Object L$9;
            boolean Z$0;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, String str, long j, long j2, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$source = channelStreamSource;
                this.$channel = channel;
                this.$providerHeaders = map;
                this.$providerId = str;
                this.$timeoutMs = j;
                this.$startMs = j2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$source, this.$channel, this.$providerHeaders, this.$providerId, this.$timeoutMs, this.$startMs, continuation);
                anonymousClass1.L$0 = obj;
                return anonymousClass1;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Code duplicated, block: B:96:0x0382  */
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r0v11 */
            /* JADX WARN: Type inference failed for: r0v30 */
            /* JADX WARN: Type inference failed for: r0v7 */
            /* JADX WARN: Type inference failed for: r34v2, types: [java.lang.Object] */
            /* JADX WARN: Type inference failed for: r5v10 */
            /* JADX WARN: Type inference failed for: r5v12, types: [T, java.util.Map] */
            /* JADX WARN: Type inference failed for: r5v32, types: [T, java.util.Map] */
            /* JADX WARN: Type inference failed for: r5v47 */
            /* JADX WARN: Type inference failed for: r5v8, types: [T] */
            /* JADX WARN: Type inference failed for: r6v2, types: [T, java.lang.Object, java.util.Map] */
            /* JADX WARN: Type inference failed for: r8v20, types: [T, java.lang.String] */
            /* JADX WARN: Type inference failed for: r8v6, types: [T, java.lang.String] */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws Throwable {
                boolean z;
                Ref.ObjectRef objectRef;
                int i;
                Call callNewCall;
                Ref.ObjectRef objectRef2;
                Ref.ObjectRef objectRef3;
                Ref.ObjectRef objectRef4;
                Ref.ObjectRef objectRef5;
                Object objExecuteCancelable;
                Object obj2;
                Ref.ObjectRef objectRef6;
                Ref.ObjectRef objectRef7;
                Ref.ObjectRef objectRef8;
                String str;
                Ref.ObjectRef objectRef9;
                ?? r0;
                Ref.ObjectRef objectRef10;
                Ref.ObjectRef objectRef11;
                Ref.ObjectRef objectRef12;
                Ref.ObjectRef objectRef13;
                Ref.ObjectRef objectRef14;
                String str2;
                byte[] bArr;
                String str3;
                byte[] bArr2;
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i2 = this.label;
                if (i2 == 0) {
                    ResultKt.throwOnFailure(obj);
                    String string = StringsKt.trim((CharSequence) this.$source.getUrl()).toString();
                    if (string.length() != 0 && (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true))) {
                        z = false;
                        if (!StringsKt.startsWith$default(string, "http://localhost/", false, 2, (Object) null)) {
                            ?? BuildProbeHeaders = ChannelStreamHealthManager.INSTANCE.buildProbeHeaders(this.$source, this.$channel, this.$providerHeaders);
                            Ref.ObjectRef objectRef15 = new Ref.ObjectRef();
                            objectRef = new Ref.ObjectRef();
                            objectRef.element = BuildProbeHeaders;
                            if (KoolResolverKt.isMediaHubMxUrl(string)) {
                                KoolPlaybackResolveResult koolPlaybackResolveResultPeekCachedKoolPlaybackUrl = KoolResolverKt.peekCachedKoolPlaybackUrl(string, KoolResolverKt.buildMediaHubMxResolverCacheKey(this.$providerId, this.$channel.getId(), string));
                                if (koolPlaybackResolveResultPeekCachedKoolPlaybackUrl == null && (koolPlaybackResolveResultPeekCachedKoolPlaybackUrl = KoolResolverKt.peekCachedKoolPlaybackUrl$default(string, null, 2, null)) == null) {
                                    return Boxing.boxBoolean(false);
                                }
                                objectRef15.element = PlayerFragmentSetupKt.normalizeLiveStreamUrl(koolPlaybackResolveResultPeekCachedKoolPlaybackUrl.getUrl());
                                objectRef.element = MapsKt.plus((Map) BuildProbeHeaders, koolPlaybackResolveResultPeekCachedKoolPlaybackUrl.getHeaders());
                            } else {
                                IframeVideoExtractor.ExtractionResult.Success cachedStream = IframeResolverPipeline.INSTANCE.getCachedStream(string);
                                if (cachedStream != null && !StringsKt.isBlank(cachedStream.getVideoUrl())) {
                                    objectRef15.element = StringsKt.trim((CharSequence) cachedStream.getVideoUrl()).toString();
                                    objectRef.element = MapsKt.plus((Map) BuildProbeHeaders, cachedStream.getHeaders());
                                } else {
                                    objectRef15.element = (PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(string) || PlayerFragmentSetupKt.isXtreamLiveUrl(string)) ? PlayerFragmentSetupKt.normalizeLiveStreamUrl(string) : string;
                                }
                            }
                            if (PlayerFragmentSetupKt.isDynamicTokenHlsUrl((String) objectRef15.element) || !SharedPlaybackSegmentCache.INSTANCE.isCacheableRequest((String) objectRef15.element)) {
                                return Boxing.boxBoolean(false);
                            }
                            i = (StringsKt.contains((CharSequence) objectRef15.element, (CharSequence) ".m3u8", true) || StringsKt.contains((CharSequence) objectRef15.element, (CharSequence) "extension=m3u8", true)) ? 1 : 0;
                            if (i != 0) {
                                callNewCall = ChannelStreamHealthManager.INSTANCE.getProbeClient().newCall(ChannelStreamHealthManager.buildRequest$default(ChannelStreamHealthManager.INSTANCE, (String) objectRef15.element, (Map) objectRef.element, null, 4, null));
                                Ref.ObjectRef objectRef16 = new Ref.ObjectRef();
                                Ref.ObjectRef objectRef17 = new Ref.ObjectRef();
                                Ref.ObjectRef objectRef18 = new Ref.ObjectRef();
                                Ref.ObjectRef objectRef19 = new Ref.ObjectRef();
                                Ref.ObjectRef objectRef20 = new Ref.ObjectRef();
                                Ref.ObjectRef objectRef21 = new Ref.ObjectRef();
                                Ref.ObjectRef objectRef22 = new Ref.ObjectRef();
                                ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                                ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1 channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1 = new ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1(objectRef15, objectRef16, objectRef17, objectRef18, this.$timeoutMs, this.$startMs, objectRef, objectRef19, objectRef20, objectRef21, objectRef22, null);
                                objectRef2 = objectRef18;
                                objectRef3 = objectRef19;
                                objectRef4 = objectRef21;
                                objectRef5 = objectRef22;
                                this.L$0 = coroutineScope;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(string);
                                this.L$2 = SpillingKt.nullOutSpilledVariable(BuildProbeHeaders);
                                this.L$3 = objectRef15;
                                this.L$4 = objectRef;
                                this.L$5 = SpillingKt.nullOutSpilledVariable(callNewCall);
                                this.L$6 = objectRef16;
                                this.L$7 = objectRef17;
                                this.L$8 = objectRef2;
                                this.L$9 = objectRef3;
                                this.L$10 = objectRef20;
                                this.L$11 = objectRef4;
                                this.L$12 = objectRef5;
                                this.I$0 = i;
                                this.label = 1;
                                objExecuteCancelable = channelStreamHealthManager.executeCancelable(callNewCall, channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1, this);
                                obj2 = coroutine_suspended;
                                if (objExecuteCancelable != obj2) {
                                    objectRef6 = objectRef17;
                                    objectRef7 = objectRef20;
                                    objectRef8 = objectRef16;
                                    str = string;
                                    objectRef9 = objectRef15;
                                    r0 = BuildProbeHeaders;
                                }
                                return obj2;
                            }
                            return Boxing.boxBoolean(false);
                        }
                    } else {
                        z = false;
                    }
                    return Boxing.boxBoolean(z);
                }
                if (i2 != 1) {
                    if (i2 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    objectRef10 = (Ref.ObjectRef) this.L$12;
                    objectRef14 = (Ref.ObjectRef) this.L$11;
                    objectRef11 = (Ref.ObjectRef) this.L$10;
                    objectRef12 = (Ref.ObjectRef) this.L$8;
                    objectRef13 = (Ref.ObjectRef) this.L$7;
                    objectRef8 = (Ref.ObjectRef) this.L$6;
                    objectRef9 = (Ref.ObjectRef) this.L$3;
                    try {
                        ResultKt.throwOnFailure(obj);
                        Result.m11376constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th) {
                        th = th;
                        Result.Companion companion = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    objectRef4 = objectRef14;
                    objectRef7 = objectRef11;
                    objectRef2 = objectRef12;
                    objectRef6 = objectRef13;
                    objectRef5 = objectRef10;
                    str2 = (String) objectRef8.element;
                    bArr = (byte[]) objectRef6.element;
                    if (str2 != null && bArr != null) {
                        SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(str2, bArr, (String) objectRef2.element);
                        if (!Intrinsics.areEqual(str2, objectRef9.element)) {
                            SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource((String) objectRef9.element, bArr, (String) objectRef2.element);
                        }
                    }
                    str3 = (String) objectRef7.element;
                    bArr2 = (byte[]) objectRef4.element;
                    if (str3 != null && bArr2 != null) {
                        SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(str3, bArr2, (String) objectRef5.element);
                    }
                    return Boxing.boxBoolean(true);
                }
                int i3 = this.I$0;
                Ref.ObjectRef objectRef23 = (Ref.ObjectRef) this.L$12;
                Ref.ObjectRef objectRef24 = (Ref.ObjectRef) this.L$11;
                objectRef7 = (Ref.ObjectRef) this.L$10;
                objectRef3 = (Ref.ObjectRef) this.L$9;
                objectRef2 = (Ref.ObjectRef) this.L$8;
                objectRef6 = (Ref.ObjectRef) this.L$7;
                Ref.ObjectRef objectRef25 = (Ref.ObjectRef) this.L$6;
                callNewCall = (Call) this.L$5;
                objectRef = (Ref.ObjectRef) this.L$4;
                Ref.ObjectRef objectRef26 = (Ref.ObjectRef) this.L$3;
                Map map = (Map) this.L$2;
                str = (String) this.L$1;
                ResultKt.throwOnFailure(obj);
                r0 = map;
                objectRef5 = objectRef23;
                objectRef8 = objectRef25;
                objectRef4 = objectRef24;
                objectRef9 = objectRef26;
                i = i3;
                obj2 = coroutine_suspended;
                objExecuteCancelable = obj;
                boolean zBooleanValue = ((Boolean) objExecuteCancelable).booleanValue();
                if (!zBooleanValue) {
                    return Boxing.boxBoolean(false);
                }
                ?? r34 = r0;
                String str4 = (String) objectRef3.element;
                String str5 = str4;
                if (str5 != null && !StringsKt.isBlank(str5)) {
                    String str6 = str;
                    if (SharedPlaybackSegmentCache.INSTANCE.isCacheableRequest(str4)) {
                        Object obj3 = obj2;
                        long jCurrentElapsedRealtimeMs$app_release = this.$timeoutMs - (ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - this.$startMs);
                        if (jCurrentElapsedRealtimeMs$app_release > 350) {
                            Ref.ObjectRef objectRef27 = objectRef;
                            Call callNewCall2 = ChannelStreamHealthManager.INSTANCE.getProbeClient().newCall(ChannelStreamHealthManager.buildRequest$default(ChannelStreamHealthManager.INSTANCE, str4, (Map) objectRef.element, null, 4, null));
                            try {
                                Result.Companion companion2 = Result.INSTANCE;
                                ChannelStreamHealthManager channelStreamHealthManager2 = ChannelStreamHealthManager.INSTANCE;
                                Ref.ObjectRef objectRef28 = objectRef3;
                                ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1 channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1 = new ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1(jCurrentElapsedRealtimeMs$app_release, str4, null);
                                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                                this.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                this.L$2 = SpillingKt.nullOutSpilledVariable(r34);
                                this.L$3 = objectRef9;
                                this.L$4 = SpillingKt.nullOutSpilledVariable(objectRef27);
                                this.L$5 = SpillingKt.nullOutSpilledVariable(callNewCall);
                                this.L$6 = objectRef8;
                                this.L$7 = objectRef6;
                                this.L$8 = objectRef2;
                                this.L$9 = SpillingKt.nullOutSpilledVariable(objectRef28);
                                this.L$10 = objectRef7;
                                this.L$11 = objectRef4;
                                this.L$12 = objectRef5;
                                this.L$13 = SpillingKt.nullOutSpilledVariable(str4);
                                this.L$14 = SpillingKt.nullOutSpilledVariable(callNewCall2);
                                this.L$15 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                                this.I$0 = i;
                                this.Z$0 = zBooleanValue;
                                this.J$0 = jCurrentElapsedRealtimeMs$app_release;
                                this.I$1 = 0;
                                this.label = 2;
                                obj2 = obj3;
                                if (channelStreamHealthManager2.executeCancelable(callNewCall2, channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1, this) != obj2) {
                                    objectRef10 = objectRef5;
                                    objectRef11 = objectRef7;
                                    objectRef12 = objectRef2;
                                    objectRef13 = objectRef6;
                                    objectRef14 = objectRef4;
                                    Result.m11376constructorimpl(Unit.INSTANCE);
                                    objectRef4 = objectRef14;
                                    objectRef7 = objectRef11;
                                    objectRef2 = objectRef12;
                                    objectRef6 = objectRef13;
                                    objectRef5 = objectRef10;
                                }
                                return obj2;
                            } catch (Throwable th2) {
                                th = th2;
                                objectRef10 = objectRef5;
                                objectRef11 = objectRef7;
                                objectRef12 = objectRef2;
                                objectRef13 = objectRef6;
                                objectRef14 = objectRef4;
                                Result.Companion companion3 = Result.INSTANCE;
                                Result.m11376constructorimpl(ResultKt.createFailure(th));
                            }
                        }
                    }
                }
                str2 = (String) objectRef8.element;
                bArr = (byte[]) objectRef6.element;
                if (str2 != null) {
                    SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(str2, bArr, (String) objectRef2.element);
                    if (!Intrinsics.areEqual(str2, objectRef9.element)) {
                        SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource((String) objectRef9.element, bArr, (String) objectRef2.element);
                    }
                }
                str3 = (String) objectRef7.element;
                bArr2 = (byte[]) objectRef4.element;
                if (str3 != null) {
                    SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(str3, bArr2, (String) objectRef5.element);
                }
                return Boxing.boxBoolean(true);
            }
        }
    }

    public final Object preWarmSourceForSeamlessSwitch(ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, long j, String str, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05692(j, channelStreamSource, channel, map, str, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    public final Object probeSourceWithPermit(ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, boolean z, boolean z2, String str, boolean z3, Continuation<? super StreamHealthRecord> continuation) throws Throwable {
        C05711 c05711;
        String string;
        ChannelStreamSource channelStreamSource2;
        Channel channel2;
        Map<String, String> map2;
        String str2;
        Semaphore semaphore;
        StreamHealthRecord streamHealthRecord;
        boolean z4;
        int i;
        StreamHealthRecord healthRecord;
        Semaphore semaphore2;
        boolean z5;
        String str3;
        boolean z6 = z2;
        boolean z7 = z3;
        if (continuation instanceof C05711) {
            c05711 = (C05711) continuation;
            if ((c05711.label & Integer.MIN_VALUE) != 0) {
                c05711.label -= Integer.MIN_VALUE;
            } else {
                c05711 = new C05711(continuation);
            }
        } else {
            c05711 = new C05711(continuation);
        }
        Object objPerformHttpProbe$app_release = c05711.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c05711.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(objPerformHttpProbe$app_release);
                string = StringsKt.trim((CharSequence) channelStreamSource.getUrl()).toString();
                if (!z && (healthRecord = getHealthRecord(string)) != null) {
                    boolean z8 = !z6 || healthRecord.getEstimatedKbps() > 0;
                    boolean z9 = healthRecord.getStatus() == StreamHealthStatus.WEB_IFRAME && !(z7 && Intrinsics.areEqual(healthRecord.getErrorDetail(), WEB_IFRAME_FAST_MARKER));
                    if ((healthRecord.getStatus() == StreamHealthStatus.HEALTHY && z8) || z9 || healthRecord.getStatus() == StreamHealthStatus.UNHEALTHY || healthRecord.getStatus() == StreamHealthStatus.DEGRADED) {
                        return healthRecord;
                    }
                }
                ConcurrentHashMap<String, StreamHealthRecord> concurrentHashMap = healthMap;
                StreamHealthRecord streamHealthRecord2 = concurrentHashMap.get(string);
                concurrentHashMap.put(string, new StreamHealthRecord(string, StreamHealthStatus.PROBING, 0, 0L, 0L, null, 0, streamHealthRecord2 != null ? streamHealthRecord2.getRebufferPenalty() : 0, 124, null));
                Semaphore semaphore3 = probeSemaphore;
                channelStreamSource2 = channelStreamSource;
                c05711.L$0 = channelStreamSource2;
                channel2 = channel;
                c05711.L$1 = channel2;
                map2 = map;
                c05711.L$2 = map2;
                str2 = str;
                c05711.L$3 = str2;
                c05711.L$4 = string;
                c05711.L$5 = SpillingKt.nullOutSpilledVariable(streamHealthRecord2);
                c05711.L$6 = semaphore3;
                c05711.Z$0 = z;
                c05711.Z$1 = z6;
                c05711.Z$2 = z7;
                c05711.I$0 = 0;
                c05711.label = 1;
                if (semaphore3.acquire(c05711) != coroutine_suspended) {
                    semaphore = semaphore3;
                    streamHealthRecord = streamHealthRecord2;
                    z4 = z;
                    i = 0;
                }
                return coroutine_suspended;
            }
            if (i2 != 1) {
                if (i2 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                int i3 = c05711.I$1;
                int i4 = c05711.I$0;
                boolean z10 = c05711.Z$2;
                boolean z11 = c05711.Z$1;
                z5 = c05711.Z$0;
                semaphore2 = (Semaphore) c05711.L$6;
                str3 = (String) c05711.L$4;
                try {
                    ResultKt.throwOnFailure(objPerformHttpProbe$app_release);
                    StreamHealthRecord streamHealthRecord3 = (StreamHealthRecord) objPerformHttpProbe$app_release;
                    semaphore2.release();
                    INSTANCE.storeProbeResult$app_release(str3, streamHealthRecord3, z5);
                    return streamHealthRecord3;
                } catch (Throwable th) {
                    th = th;
                    semaphore2.release();
                    throw th;
                }
            }
            i = c05711.I$0;
            boolean z12 = c05711.Z$2;
            boolean z13 = c05711.Z$1;
            z4 = c05711.Z$0;
            semaphore = (Semaphore) c05711.L$6;
            StreamHealthRecord streamHealthRecord4 = (StreamHealthRecord) c05711.L$5;
            string = (String) c05711.L$4;
            String str4 = (String) c05711.L$3;
            Map<String, String> map3 = (Map) c05711.L$2;
            Channel channel3 = (Channel) c05711.L$1;
            channelStreamSource2 = (ChannelStreamSource) c05711.L$0;
            ResultKt.throwOnFailure(objPerformHttpProbe$app_release);
            z7 = z12;
            z6 = z13;
            str2 = str4;
            map2 = map3;
            streamHealthRecord = streamHealthRecord4;
            channel2 = channel3;
            ChannelStreamHealthManager channelStreamHealthManager = INSTANCE;
            c05711.L$0 = SpillingKt.nullOutSpilledVariable(channelStreamSource2);
            c05711.L$1 = SpillingKt.nullOutSpilledVariable(channel2);
            c05711.L$2 = SpillingKt.nullOutSpilledVariable(map2);
            c05711.L$3 = SpillingKt.nullOutSpilledVariable(str2);
            c05711.L$4 = string;
            c05711.L$5 = SpillingKt.nullOutSpilledVariable(streamHealthRecord);
            c05711.L$6 = semaphore;
            c05711.Z$0 = z4;
            c05711.Z$1 = z6;
            c05711.Z$2 = z7;
            c05711.I$0 = i;
            c05711.I$1 = 0;
            c05711.label = 2;
            objPerformHttpProbe$app_release = channelStreamHealthManager.performHttpProbe$app_release(channelStreamSource2, channel2, map2, z6, str2, z7, c05711);
            if (objPerformHttpProbe$app_release != coroutine_suspended) {
                z5 = z4;
                semaphore2 = semaphore;
                str3 = string;
                StreamHealthRecord streamHealthRecord5 = (StreamHealthRecord) objPerformHttpProbe$app_release;
                semaphore2.release();
                INSTANCE.storeProbeResult$app_release(str3, streamHealthRecord5, z5);
                return streamHealthRecord5;
            }
            return coroutine_suspended;
        } catch (Throwable th2) {
            th = th2;
            semaphore2 = semaphore;
            semaphore2.release();
            throw th;
        }
    }

    static /* synthetic */ Object probeSourceWithPermit$default(ChannelStreamHealthManager channelStreamHealthManager, ChannelStreamSource channelStreamSource, Channel channel, Map map, boolean z, boolean z2, String str, boolean z3, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            z = false;
        }
        if ((i & 16) != 0) {
            z2 = false;
        }
        if ((i & 32) != 0) {
            str = null;
        }
        if ((i & 64) != 0) {
            z3 = false;
        }
        return channelStreamHealthManager.probeSourceWithPermit(channelStreamSource, channel, map, z, z2, str, z3, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:14:0x002b  */
    /* JADX WARN: Code duplicated, block: B:16:0x002e  */
    /* JADX WARN: Code duplicated, block: B:22:0x0042  */
    /* JADX WARN: Code duplicated, block: B:24:0x0045  */
    /* JADX WARN: Code duplicated, block: B:32:0x005c  */
    /* JADX WARN: Code duplicated, block: B:37:0x006c  */
    /* JADX WARN: Code duplicated, block: B:53:0x0099  */
    /* JADX WARN: Code duplicated, block: B:58:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:79:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:86:0x00fc A[PHI: r11
      0x00fc: PHI (r11v7 java.lang.String) = (r11v4 java.lang.String), (r11v6 java.lang.String), (r11v8 java.lang.String) binds: [B:80:0x00e7, B:85:0x00fa, B:73:0x00d4] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:9:0x001b  */
    public final Map<String, String> buildProbeHeaders(ChannelStreamSource source, Channel channel, Map<String, String> providerHeaders) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String userAgent = source.getUserAgent();
        String str = null;
        if (userAgent == null) {
            userAgent = channel.getUserAgent();
            if (userAgent != null || StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent == null) {
                if (providerHeaders != null || (userAgent = providerHeaders.get("User-Agent")) == null || StringsKt.isBlank(userAgent)) {
                    userAgent = null;
                }
                if (userAgent == null) {
                    userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0";
                }
            }
        } else {
            if (StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent == null) {
                userAgent = channel.getUserAgent();
                if (userAgent != null) {
                    userAgent = null;
                } else {
                    userAgent = null;
                }
                if (userAgent == null) {
                    if (providerHeaders != null) {
                        userAgent = null;
                    } else {
                        userAgent = null;
                    }
                    if (userAgent == null) {
                        userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0";
                    }
                }
            }
        }
        String referrer = source.getReferrer();
        if (referrer == null) {
            referrer = channel.getReferrer();
            if (referrer != null || StringsKt.isBlank(referrer)) {
                referrer = null;
            }
            if (referrer == null && (providerHeaders == null || (referrer = providerHeaders.get(HttpHeaders.REFERER)) == null || StringsKt.isBlank(referrer))) {
                referrer = null;
            }
        } else {
            if (StringsKt.isBlank(referrer)) {
                referrer = null;
            }
            if (referrer == null) {
                referrer = channel.getReferrer();
                if (referrer != null) {
                    referrer = null;
                } else {
                    referrer = null;
                }
                if (referrer == null) {
                    referrer = null;
                }
            }
        }
        String origin = source.getOrigin();
        if (origin == null) {
            origin = channel.getOrigin();
            if (origin != null || StringsKt.isBlank(origin)) {
                origin = null;
            }
            if (origin == null && (providerHeaders == null || (origin = providerHeaders.get(HttpHeaders.ORIGIN)) == null || StringsKt.isBlank(origin))) {
                origin = null;
            }
        } else {
            if (StringsKt.isBlank(origin)) {
                origin = null;
            }
            if (origin == null) {
                origin = channel.getOrigin();
                if (origin != null) {
                    origin = null;
                } else {
                    origin = null;
                }
                if (origin == null) {
                    origin = null;
                }
            }
        }
        String cookie = source.getCookie();
        if (cookie == null) {
            cookie = channel.getCookie();
            if (cookie != null || StringsKt.isBlank(cookie)) {
                cookie = null;
            }
            if (cookie == null || (providerHeaders != null && (cookie = providerHeaders.get(HttpHeaders.COOKIE)) != null && !StringsKt.isBlank(cookie))) {
                str = cookie;
            }
        } else {
            if (StringsKt.isBlank(cookie)) {
                cookie = null;
            }
            if (cookie == null) {
                cookie = channel.getCookie();
                if (cookie != null) {
                    cookie = null;
                } else {
                    cookie = null;
                }
                if (cookie == null) {
                    str = cookie;
                } else {
                    str = cookie;
                }
            } else {
                str = cookie;
            }
        }
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        linkedHashMap2.put("User-Agent", userAgent);
        if (referrer != null) {
            linkedHashMap2.put(HttpHeaders.REFERER, referrer);
        }
        if (origin != null) {
            linkedHashMap2.put(HttpHeaders.ORIGIN, origin);
        }
        if (str != null) {
            linkedHashMap2.put(HttpHeaders.COOKIE, str);
        }
        return linkedHashMap2;
    }

    static /* synthetic */ Request buildRequest$default(ChannelStreamHealthManager channelStreamHealthManager, String str, Map map, String str2, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        return channelStreamHealthManager.buildRequest(str, map, str2);
    }

    private final Request buildRequest(String url, Map<String, String> headers, String rangeHeader) {
        Request.Builder builder = new Request.Builder().url(url).get();
        for (Map.Entry<String, String> entry : headers.entrySet()) {
            builder.header(entry.getKey(), entry.getValue());
        }
        if (rangeHeader != null) {
            builder.header("Range", rangeHeader);
        }
        return builder.build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b2\u0018\u00002\u00020\u0001:\u0002\u0004\u0005B\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0002\u0006\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;", "", "<init>", "()V", "Record", "HtmlPageDetected", "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;", "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static abstract class DirectProbeOutcome {
        public /* synthetic */ DirectProbeOutcome(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
        @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;", "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;", "record", "Lcom/gunes/tv/StreamHealthRecord;", "<init>", "(Lcom/gunes/tv/StreamHealthRecord;)V", "getRecord", "()Lcom/gunes/tv/StreamHealthRecord;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Record extends DirectProbeOutcome {
            public static final int $stable = 0;
            private final StreamHealthRecord record;

            public static /* synthetic */ Record copy$default(Record record, StreamHealthRecord streamHealthRecord, int i, Object obj) {
                if ((i & 1) != 0) {
                    streamHealthRecord = record.record;
                }
                return record.copy(streamHealthRecord);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final StreamHealthRecord getRecord() {
                return this.record;
            }

            public final Record copy(StreamHealthRecord record) {
                Intrinsics.checkNotNullParameter(record, "record");
                return new Record(record);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                return (other instanceof Record) && Intrinsics.areEqual(this.record, ((Record) other).record);
            }

            public int hashCode() {
                return this.record.hashCode();
            }

            public String toString() {
                return "Record(record=" + this.record + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Record(StreamHealthRecord record) {
                super(null);
                Intrinsics.checkNotNullParameter(record, "record");
                this.record = record;
            }

            public final StreamHealthRecord getRecord() {
                return this.record;
            }
        }

        private DirectProbeOutcome() {
        }

        /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
        @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;", "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;", "httpCode", "", "latencyMs", "", "<init>", "(IJ)V", "getHttpCode", "()I", "getLatencyMs", "()J", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class HtmlPageDetected extends DirectProbeOutcome {
            public static final int $stable = 0;
            private final int httpCode;
            private final long latencyMs;

            public static /* synthetic */ HtmlPageDetected copy$default(HtmlPageDetected htmlPageDetected, int i, long j, int i2, Object obj) {
                if ((i2 & 1) != 0) {
                    i = htmlPageDetected.httpCode;
                }
                if ((i2 & 2) != 0) {
                    j = htmlPageDetected.latencyMs;
                }
                return htmlPageDetected.copy(i, j);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final int getHttpCode() {
                return this.httpCode;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final long getLatencyMs() {
                return this.latencyMs;
            }

            public final HtmlPageDetected copy(int httpCode, long latencyMs) {
                return new HtmlPageDetected(httpCode, latencyMs);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof HtmlPageDetected)) {
                    return false;
                }
                HtmlPageDetected htmlPageDetected = (HtmlPageDetected) other;
                return this.httpCode == htmlPageDetected.httpCode && this.latencyMs == htmlPageDetected.latencyMs;
            }

            public int hashCode() {
                return (Integer.hashCode(this.httpCode) * 31) + Long.hashCode(this.latencyMs);
            }

            public String toString() {
                return "HtmlPageDetected(httpCode=" + this.httpCode + ", latencyMs=" + this.latencyMs + ")";
            }

            public HtmlPageDetected(int i, long j) {
                super(null);
                this.httpCode = i;
                this.latencyMs = j;
            }

            public final int getHttpCode() {
                return this.httpCode;
            }

            public final long getLatencyMs() {
                return this.latencyMs;
            }
        }
    }

    public static /* synthetic */ Object performHttpProbe$app_release$default(ChannelStreamHealthManager channelStreamHealthManager, ChannelStreamSource channelStreamSource, Channel channel, Map map, boolean z, String str, boolean z2, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            z = false;
        }
        if ((i & 16) != 0) {
            str = null;
        }
        if ((i & 32) != 0) {
            z2 = false;
        }
        return channelStreamHealthManager.performHttpProbe$app_release(channelStreamSource, channel, map, z, str, z2, continuation);
    }

    public final Object performHttpProbe$app_release(ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, boolean z, String str, boolean z2, Continuation<? super StreamHealthRecord> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new ChannelStreamHealthManager$performHttpProbe$2(channelStreamSource, channel, map, str, z2, z, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:33:0x0116  */
    /* JADX WARN: Code duplicated, block: B:35:0x011b  */
    /* JADX WARN: Code duplicated, block: B:41:0x013d  */
    /* JADX WARN: Code duplicated, block: B:48:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    public final Object resolveAndProbeHtmlIframe(final String str, final Map<String, String> map, boolean z, long j, int i, long j2, Continuation<? super StreamHealthRecord> continuation) throws Throwable {
        C05721 c05721;
        long j3;
        String str2;
        int i2;
        long j4;
        Map<String, String> map2;
        boolean z2;
        String str3;
        ResolvedStreamCandidate resolvedStreamCandidate;
        String str4;
        long j5;
        DirectProbeOutcome directProbeOutcome;
        StreamHealthRecord record;
        Object objM11376constructorimpl;
        if (continuation instanceof C05721) {
            c05721 = (C05721) continuation;
            if ((c05721.label & Integer.MIN_VALUE) != 0) {
                c05721.label -= Integer.MIN_VALUE;
            } else {
                c05721 = new C05721(continuation);
            }
        } else {
            c05721 = new C05721(continuation);
        }
        Object objRunBlockingWithTimeout = c05721.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c05721.label;
        if (i3 != 0) {
            if (i3 == 1) {
                long j6 = c05721.J$1;
                i2 = c05721.I$0;
                j4 = c05721.J$0;
                z2 = c05721.Z$0;
                map2 = (Map) c05721.L$1;
                String str5 = (String) c05721.L$0;
                ResultKt.throwOnFailure(objRunBlockingWithTimeout);
                str2 = str5;
                j3 = j6;
            } else {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                long j7 = c05721.J$1;
                int i4 = c05721.I$0;
                j5 = c05721.J$0;
                boolean z3 = c05721.Z$0;
                resolvedStreamCandidate = (ResolvedStreamCandidate) c05721.L$2;
                str4 = (String) c05721.L$0;
                ResultKt.throwOnFailure(objRunBlockingWithTimeout);
            }
            directProbeOutcome = (DirectProbeOutcome) objRunBlockingWithTimeout;
            if (directProbeOutcome instanceof DirectProbeOutcome.HtmlPageDetected) {
                DirectProbeOutcome.HtmlPageDetected htmlPageDetected = (DirectProbeOutcome.HtmlPageDetected) directProbeOutcome;
                return new StreamHealthRecord(str4, StreamHealthStatus.WEB_IFRAME, htmlPageDetected.getHttpCode(), htmlPageDetected.getLatencyMs(), 0L, WEB_IFRAME_TIER2_MARKER, 0, 0, 208, null);
            }
            if (directProbeOutcome instanceof DirectProbeOutcome.Record) {
                throw new NoWhenBranchMatchedException();
            }
            record = ((DirectProbeOutcome.Record) directProbeOutcome).getRecord();
            if (record.getStatus() != StreamHealthStatus.HEALTHY || record.getStatus() == StreamHealthStatus.DEGRADED) {
                long jCoerceAtLeast = RangesKt.coerceAtLeast(currentElapsedRealtimeMs$app_release() - j5, 1L);
                try {
                    Result.Companion companion = Result.INSTANCE;
                    ChannelStreamHealthManager channelStreamHealthManager = this;
                    IframeResolverPipeline.INSTANCE.recordExtractionSuccess(GunesTvApp.INSTANCE.getAppContext(), str4, new IframeVideoExtractor.ExtractionResult.Success(resolvedStreamCandidate.getStreamUrl(), resolvedStreamCandidate.getHeaders(), resolvedStreamCandidate.getDetectedReferer(), resolvedStreamCandidate.getDetectedFormat(), resolvedStreamCandidate.getSubtitles()), resolvedStreamCandidate.getResolverId(), jCoerceAtLeast);
                    objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Result.m11375boximpl(objM11376constructorimpl);
            } else {
                IframeResolverPipeline.INSTANCE.invalidateCachedStream(str4, resolvedStreamCandidate.getStreamUrl());
            }
            return record;
        }
        ResultKt.throwOnFailure(objRunBlockingWithTimeout);
        Function0 function0 = new Function0() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelStreamHealthManager.resolveAndProbeHtmlIframe$lambda$0(str, map);
            }
        };
        c05721.L$0 = str;
        c05721.L$1 = map;
        c05721.Z$0 = z;
        c05721.J$0 = j;
        c05721.I$0 = i;
        j3 = j2;
        c05721.J$1 = j3;
        c05721.label = 1;
        objRunBlockingWithTimeout = runBlockingWithTimeout(DEEP_RESOLVE_TIMEOUT_MS, function0, c05721);
        if (objRunBlockingWithTimeout != coroutine_suspended) {
            str2 = str;
            i2 = i;
            j4 = j;
            map2 = map;
            z2 = z;
        }
        return coroutine_suspended;
        ResolvedStreamCandidate resolvedStreamCandidate2 = (ResolvedStreamCandidate) objRunBlockingWithTimeout;
        if (resolvedStreamCandidate2 == null || StringsKt.isBlank(resolvedStreamCandidate2.getStreamUrl())) {
            StreamHealthStatus streamHealthStatus = StreamHealthStatus.WEB_IFRAME;
            if (i2 == 403) {
                str3 = "Tarayıcı doğrulaması (403)";
            } else {
                str3 = WEB_IFRAME_TIER2_MARKER;
            }
            return new StreamHealthRecord(str2, streamHealthStatus, i2, j3, 0L, str3, 0, 0, 208, null);
        }
        Map<String, String> mapPlus = MapsKt.plus(map2, resolvedStreamCandidate2.getHeaders());
        String streamUrl = resolvedStreamCandidate2.getStreamUrl();
        c05721.L$0 = str2;
        c05721.L$1 = SpillingKt.nullOutSpilledVariable(map2);
        c05721.L$2 = resolvedStreamCandidate2;
        c05721.L$3 = SpillingKt.nullOutSpilledVariable(mapPlus);
        c05721.Z$0 = z2;
        c05721.J$0 = j4;
        c05721.I$0 = i2;
        c05721.J$1 = j3;
        c05721.label = 2;
        Object objProbeDirectMediaUrl = probeDirectMediaUrl(str2, streamUrl, mapPlus, z2, j4, c05721);
        if (objProbeDirectMediaUrl != coroutine_suspended) {
            objRunBlockingWithTimeout = objProbeDirectMediaUrl;
            resolvedStreamCandidate = resolvedStreamCandidate2;
            str4 = str2;
            j5 = j4;
            directProbeOutcome = (DirectProbeOutcome) objRunBlockingWithTimeout;
            if (directProbeOutcome instanceof DirectProbeOutcome.HtmlPageDetected) {
                DirectProbeOutcome.HtmlPageDetected htmlPageDetected2 = (DirectProbeOutcome.HtmlPageDetected) directProbeOutcome;
                return new StreamHealthRecord(str4, StreamHealthStatus.WEB_IFRAME, htmlPageDetected2.getHttpCode(), htmlPageDetected2.getLatencyMs(), 0L, WEB_IFRAME_TIER2_MARKER, 0, 0, 208, null);
            }
            if (directProbeOutcome instanceof DirectProbeOutcome.Record) {
                throw new NoWhenBranchMatchedException();
            }
            record = ((DirectProbeOutcome.Record) directProbeOutcome).getRecord();
            if (record.getStatus() != StreamHealthStatus.HEALTHY) {
                long jCoerceAtLeast2 = RangesKt.coerceAtLeast(currentElapsedRealtimeMs$app_release() - j5, 1L);
                Result.Companion companion3 = Result.INSTANCE;
                ChannelStreamHealthManager channelStreamHealthManager2 = this;
                IframeResolverPipeline.INSTANCE.recordExtractionSuccess(GunesTvApp.INSTANCE.getAppContext(), str4, new IframeVideoExtractor.ExtractionResult.Success(resolvedStreamCandidate.getStreamUrl(), resolvedStreamCandidate.getHeaders(), resolvedStreamCandidate.getDetectedReferer(), resolvedStreamCandidate.getDetectedFormat(), resolvedStreamCandidate.getSubtitles()), resolvedStreamCandidate.getResolverId(), jCoerceAtLeast2);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                Result.m11375boximpl(objM11376constructorimpl);
            } else {
                long jCoerceAtLeast3 = RangesKt.coerceAtLeast(currentElapsedRealtimeMs$app_release() - j5, 1L);
                Result.Companion companion4 = Result.INSTANCE;
                ChannelStreamHealthManager channelStreamHealthManager3 = this;
                IframeResolverPipeline.INSTANCE.recordExtractionSuccess(GunesTvApp.INSTANCE.getAppContext(), str4, new IframeVideoExtractor.ExtractionResult.Success(resolvedStreamCandidate.getStreamUrl(), resolvedStreamCandidate.getHeaders(), resolvedStreamCandidate.getDetectedReferer(), resolvedStreamCandidate.getDetectedFormat(), resolvedStreamCandidate.getSubtitles()), resolvedStreamCandidate.getResolverId(), jCoerceAtLeast3);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                Result.m11375boximpl(objM11376constructorimpl);
            }
            return record;
        }
        return coroutine_suspended;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ResolvedStreamCandidate resolveAndProbeHtmlIframe$lambda$0(String str, Map map) {
        return IframeResolverPipeline.INSTANCE.tryResolveNativeSync(str, map);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:71:0x028e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:72:0x028f  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x0304, code lost:
    
        if (r3 == r15) goto L74;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r26v1 */
    /* JADX WARN: Type inference failed for: r26v2 */
    /* JADX WARN: Type inference failed for: r26v3, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r26v4, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r26v5 */
    /* JADX WARN: Type inference failed for: r26v7 */
    /* JADX WARN: Type inference failed for: r26v8 */
    /* JADX WARN: Type inference failed for: r27v0, types: [T, java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r27v1 */
    /* JADX WARN: Type inference failed for: r27v5 */
    /* JADX WARN: Type inference failed for: r27v8 */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v4 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object probeDirectMediaUrl(java.lang.String r26, java.lang.String r27, java.util.Map<java.lang.String, java.lang.String> r28, boolean r29, long r30, kotlin.coroutines.Continuation<? super com.gunes.tv.ChannelStreamHealthManager.DirectProbeOutcome> r32) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 835
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelStreamHealthManager.probeDirectMediaUrl(java.lang.String, java.lang.String, java.util.Map, boolean, long, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.Object, kotlin.jvm.functions.Function2, kotlin.jvm.functions.Function2<? super okhttp3.Response, ? super kotlin.coroutines.Continuation<? super T>, ? extends java.lang.Object>] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v5, types: [kotlinx.coroutines.DisposableHandle] */
    /* JADX WARN: Type inference failed for: r7v8, types: [kotlinx.coroutines.DisposableHandle] */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v3, types: [kotlinx.coroutines.DisposableHandle] */
    /* JADX WARN: Type inference failed for: r8v6, types: [java.lang.Object, kotlinx.coroutines.DisposableHandle] */
    public final <T> Object executeCancelable(final Call call, Function2<? super Response, ? super Continuation<? super T>, ? extends Object> function2, Continuation<? super T> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        ?? InvokeOnCompletion;
        Throwable th;
        Closeable closeable;
        ?? r7;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        try {
            if (i != 0) {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                int i2 = anonymousClass1.I$0;
                closeable = (Closeable) anonymousClass1.L$3;
                function2 = (Function2<? super Response, ? super Continuation<? super T>, ? extends Object>) ((DisposableHandle) anonymousClass1.L$2);
                try {
                    ResultKt.throwOnFailure(obj);
                    r7 = function2;
                    CloseableKt.closeFinally(closeable, null);
                    r7.dispose();
                    return obj;
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        throw th;
                    } catch (Throwable th3) {
                        CloseableKt.closeFinally(closeable, th);
                        throw th3;
                    }
                }
            }
            ResultKt.throwOnFailure(obj);
            InvokeOnCompletion = JobKt.getJob(anonymousClass1.get$context()).invokeOnCompletion(new Function1() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj2) {
                    return ChannelStreamHealthManager.executeCancelable$lambda$0(call, (Throwable) obj2);
                }
            });
            try {
                Response responseExecute = call.execute();
                try {
                    Response response = responseExecute;
                    anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(call);
                    anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(function2);
                    anonymousClass1.L$2 = InvokeOnCompletion;
                    anonymousClass1.L$3 = responseExecute;
                    anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(response);
                    anonymousClass1.I$0 = 0;
                    anonymousClass1.label = 1;
                    Object objInvoke = function2.invoke(response, anonymousClass1);
                    if (objInvoke == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    r7 = InvokeOnCompletion;
                    obj = objInvoke;
                    closeable = responseExecute;
                    CloseableKt.closeFinally(closeable, null);
                    r7.dispose();
                    return obj;
                } catch (Throwable th4) {
                    function2 = InvokeOnCompletion;
                    th = th4;
                    closeable = responseExecute;
                    throw th;
                }
            } catch (Throwable th5) {
                th = th5;
                InvokeOnCompletion.dispose();
                throw th;
            }
        } catch (Throwable th6) {
            th = th6;
            InvokeOnCompletion = function2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit executeCancelable$lambda$0(Call call, Throwable th) {
        call.cancel();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object resolveHlsSegmentUrlForSpeedProbe(String str, String str2, Map<String, String> map, Continuation<? super String> continuation) {
        C05741 c05741;
        Throwable th;
        Object objM11376constructorimpl;
        if (continuation instanceof C05741) {
            c05741 = (C05741) continuation;
            if ((c05741.label & Integer.MIN_VALUE) != 0) {
                c05741.label -= Integer.MIN_VALUE;
            } else {
                c05741 = new C05741(continuation);
            }
        } else {
            c05741 = new C05741(continuation);
        }
        Object objExecuteCancelable = c05741.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c05741.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objExecuteCancelable);
            if (!StringsKt.contains((CharSequence) str, (CharSequence) "#EXT-X-STREAM-INF", true)) {
                return extractLastMediaSegmentUrl(str, str2);
            }
            String strExtractFirstPlaylistCandidate = extractFirstPlaylistCandidate(str);
            if (strExtractFirstPlaylistCandidate == null) {
                return null;
            }
            String strResolveRelativeUrl = resolveRelativeUrl(str2, strExtractFirstPlaylistCandidate);
            try {
                Result.Companion companion = Result.INSTANCE;
                ChannelStreamHealthManager channelStreamHealthManager = this;
                try {
                    Call callNewCall = getProbeClient().newCall(buildRequest$default(this, strResolveRelativeUrl, map, null, 4, null));
                    ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1 channelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1 = new ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1(this, null);
                    c05741.L$0 = SpillingKt.nullOutSpilledVariable(str);
                    c05741.L$1 = SpillingKt.nullOutSpilledVariable(str2);
                    c05741.L$2 = SpillingKt.nullOutSpilledVariable(map);
                    c05741.L$3 = SpillingKt.nullOutSpilledVariable(strExtractFirstPlaylistCandidate);
                    c05741.L$4 = SpillingKt.nullOutSpilledVariable(strResolveRelativeUrl);
                    c05741.L$5 = SpillingKt.nullOutSpilledVariable(this);
                    c05741.L$6 = SpillingKt.nullOutSpilledVariable(callNewCall);
                    c05741.I$0 = 0;
                    c05741.label = 1;
                    objExecuteCancelable = executeCancelable(callNewCall, channelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1, c05741);
                    if (objExecuteCancelable == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    th = th;
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            } catch (Throwable th3) {
                th = th3;
                th = th;
                Result.Companion companion3 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i2 = c05741.I$0;
            try {
                ResultKt.throwOnFailure(objExecuteCancelable);
            } catch (Throwable th4) {
                th = th4;
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
        objM11376constructorimpl = Result.m11376constructorimpl((String) objExecuteCancelable);
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            return null;
        }
        return objM11376constructorimpl;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:46:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:53:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:57:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:60:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:61:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Instruction removed from duplicated block: B:61:0x00ca, please report this as an issue */
    public final Object measureSegmentDownloadRecord(String str, String str2, Map<String, String> map, int i, long j, Continuation<? super StreamHealthRecord> continuation) throws Throwable {
        C05671 c05671;
        String str3;
        int i2;
        long j2;
        String str4;
        StreamHealthStatus streamHealthStatus;
        String str5;
        if (continuation instanceof C05671) {
            c05671 = (C05671) continuation;
            if ((c05671.label & Integer.MIN_VALUE) != 0) {
                c05671.label -= Integer.MIN_VALUE;
            } else {
                c05671 = new C05671(continuation);
            }
        } else {
            c05671 = new C05671(continuation);
        }
        Object objExecuteCancelable = c05671.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c05671.label;
        boolean z = true;
        if (i3 == 0) {
            ResultKt.throwOnFailure(objExecuteCancelable);
            Call callNewCall = getProbeClient().newCall(buildRequest(str2, map, null));
            try {
                str3 = str;
                i2 = i;
                j2 = j;
                try {
                    C05682 c05682 = new C05682(str3, j2, i2, callNewCall, null);
                    str3 = str;
                    try {
                        c05671.L$0 = str3;
                        c05671.L$1 = SpillingKt.nullOutSpilledVariable(str2);
                        c05671.L$2 = SpillingKt.nullOutSpilledVariable(map);
                        c05671.L$3 = SpillingKt.nullOutSpilledVariable(callNewCall);
                        i2 = i;
                        try {
                            c05671.I$0 = i2;
                            j2 = j;
                            c05671.J$0 = j2;
                            c05671.label = 1;
                            objExecuteCancelable = executeCancelable(callNewCall, c05682, c05671);
                            if (objExecuteCancelable == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } catch (Exception e) {
                            e = e;
                            j2 = j;
                            str4 = str3;
                            if (!(e instanceof SocketTimeoutException)) {
                                z = false;
                            }
                            if (z) {
                                streamHealthStatus = StreamHealthStatus.DEGRADED;
                            } else {
                                streamHealthStatus = StreamHealthStatus.UNHEALTHY;
                            }
                            StreamHealthStatus streamHealthStatus2 = streamHealthStatus;
                            if (!z) {
                                i2 = -1;
                            }
                            int i4 = i2;
                            if (z) {
                                str5 = "Segment zaman aşımı";
                            } else {
                                str5 = "Segment " + e.getClass().getSimpleName();
                            }
                            return new StreamHealthRecord(str4, streamHealthStatus2, i4, j2, 0L, str5, 0, 0, 208, null);
                        }
                    } catch (Exception e2) {
                        e = e2;
                        i2 = i;
                        j2 = j;
                        str4 = str3;
                        if (!(e instanceof SocketTimeoutException) && !(e instanceof InterruptedIOException)) {
                            z = false;
                        }
                        if (z) {
                            streamHealthStatus = StreamHealthStatus.DEGRADED;
                        } else {
                            streamHealthStatus = StreamHealthStatus.UNHEALTHY;
                        }
                        StreamHealthStatus streamHealthStatus3 = streamHealthStatus;
                        if (!z) {
                            i2 = -1;
                        }
                        int i5 = i2;
                        if (z) {
                            str5 = "Segment zaman aşımı";
                        } else {
                            str5 = "Segment " + e.getClass().getSimpleName();
                        }
                        return new StreamHealthRecord(str4, streamHealthStatus3, i5, j2, 0L, str5, 0, 0, 208, null);
                    }
                } catch (Exception e3) {
                    e = e3;
                    str4 = str3;
                    if (!(e instanceof SocketTimeoutException)) {
                        z = false;
                    }
                    if (z) {
                        streamHealthStatus = StreamHealthStatus.DEGRADED;
                    } else {
                        streamHealthStatus = StreamHealthStatus.UNHEALTHY;
                    }
                    StreamHealthStatus streamHealthStatus4 = streamHealthStatus;
                    if (!z) {
                        i2 = -1;
                    }
                    int i6 = i2;
                    if (z) {
                        str5 = "Segment zaman aşımı";
                    } else {
                        str5 = "Segment " + e.getClass().getSimpleName();
                    }
                    return new StreamHealthRecord(str4, streamHealthStatus4, i6, j2, 0L, str5, 0, 0, 208, null);
                }
            } catch (Exception e4) {
                e = e4;
                str3 = str;
            }
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j3 = c05671.J$0;
            int i7 = c05671.I$0;
            String str6 = (String) c05671.L$0;
            try {
                ResultKt.throwOnFailure(objExecuteCancelable);
                str3 = str6;
                j2 = j3;
                i2 = i7;
            } catch (Exception e5) {
                e = e5;
                str4 = str6;
                j2 = j3;
                i2 = i7;
                if (!(e instanceof SocketTimeoutException)) {
                    z = false;
                }
                if (z) {
                    streamHealthStatus = StreamHealthStatus.DEGRADED;
                } else {
                    streamHealthStatus = StreamHealthStatus.UNHEALTHY;
                }
                StreamHealthStatus streamHealthStatus5 = streamHealthStatus;
                if (!z) {
                    i2 = -1;
                }
                int i8 = i2;
                if (z) {
                    str5 = "Segment zaman aşımı";
                } else {
                    str5 = "Segment " + e.getClass().getSimpleName();
                }
                return new StreamHealthRecord(str4, streamHealthStatus5, i8, j2, 0L, str5, 0, 0, 208, null);
            }
        }
        return (StreamHealthRecord) objExecuteCancelable;
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$measureSegmentDownloadRecord$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/StreamHealthRecord;", "resp", "Lokhttp3/Response;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$measureSegmentDownloadRecord$2", f = "ChannelStreamHealthManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05682 extends SuspendLambda implements Function2<Response, Continuation<? super StreamHealthRecord>, Object> {
        final /* synthetic */ Call $segCall;
        final /* synthetic */ String $sourceUrl;
        final /* synthetic */ int $stage1Code;
        final /* synthetic */ long $stage1LatencyMs;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05682(String str, long j, int i, Call call, Continuation<? super C05682> continuation) {
            super(2, continuation);
            this.$sourceUrl = str;
            this.$stage1LatencyMs = j;
            this.$stage1Code = i;
            this.$segCall = call;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05682 c05682 = new C05682(this.$sourceUrl, this.$stage1LatencyMs, this.$stage1Code, this.$segCall, continuation);
            c05682.L$0 = obj;
            return c05682;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(Response response, Continuation<? super StreamHealthRecord> continuation) {
            return ((C05682) create(response, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            int i;
            Response response = (Response) this.L$0;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            int iCode = response.code();
            if (!response.getIsSuccessful() && iCode != 206) {
                return new StreamHealthRecord(this.$sourceUrl, StreamHealthStatus.UNHEALTHY, iCode, this.$stage1LatencyMs, 0L, "Segment HTTP " + iCode, 0, 0, 208, null);
            }
            ResponseBody responseBodyBody = response.body();
            InputStream inputStreamByteStream = responseBodyBody != null ? responseBodyBody.byteStream() : null;
            if (inputStreamByteStream == null) {
                return new StreamHealthRecord(this.$sourceUrl, StreamHealthStatus.UNHEALTHY, iCode, this.$stage1LatencyMs, 0L, "Segment boş", 0, 0, 208, null);
            }
            long jCurrentElapsedRealtimeMs$app_release = ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release();
            byte[] bArr = new byte[16384];
            int i2 = 0;
            while (i2 < 262144 && (ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release < ChannelStreamHealthManager.SEGMENT_PROBE_MAX_DURATION_MS || i2 <= 0)) {
                try {
                    i = inputStreamByteStream.read(bArr, 0, Math.min(16384, 262144 - i2));
                } catch (IOException unused) {
                    if (i2 <= 0) {
                        throw new IOException("Segment okuma hatası");
                    }
                    i = -1;
                }
                if (i <= 0) {
                    break;
                }
                i2 += i;
            }
            if (i2 >= 262144 || ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release >= ChannelStreamHealthManager.SEGMENT_PROBE_MAX_DURATION_MS) {
                ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                Call call = this.$segCall;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    call.cancel();
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            }
            if (i2 <= 0) {
                return new StreamHealthRecord(this.$sourceUrl, StreamHealthStatus.UNHEALTHY, iCode, this.$stage1LatencyMs, 0L, "Segment boş", 0, 0, 208, null);
            }
            int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((((long) i2) * 8) / RangesKt.coerceAtLeast(ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release, 1L)), 1);
            if (1 <= iCoerceAtLeast && iCoerceAtLeast < 1200) {
                return new StreamHealthRecord(this.$sourceUrl, StreamHealthStatus.DEGRADED, this.$stage1Code, this.$stage1LatencyMs, 0L, "Yavaş (~" + iCoerceAtLeast + " kbps)", iCoerceAtLeast, 0, 144, null);
            }
            return new StreamHealthRecord(this.$sourceUrl, StreamHealthStatus.HEALTHY, this.$stage1Code, this.$stage1LatencyMs, 0L, null, iCoerceAtLeast, 0, 176, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final byte[] readBoundedBytes(InputStream stream, int maxBytes) throws IOException {
        if (stream == null || maxBytes <= 0) {
            return new byte[0];
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.min(maxBytes, 16384));
        byte[] bArr = new byte[8192];
        int i = 0;
        while (i < maxBytes) {
            int i2 = stream.read(bArr, 0, Math.min(8192, maxBytes - i));
            if (i2 <= 0) {
                break;
            }
            byteArrayOutputStream.write(bArr, 0, i2);
            i += i2;
        }
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        Intrinsics.checkNotNullExpressionValue(byteArray, "toByteArray(...)");
        return byteArray;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final byte[] readBoundedBytesWithTimeBudget(InputStream stream, int maxBytes, long maxDurationMs) throws IOException {
        if (stream == null || maxBytes <= 0) {
            return null;
        }
        long jCurrentElapsedRealtimeMs$app_release = currentElapsedRealtimeMs$app_release();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.min(maxBytes, 65536));
        byte[] bArr = new byte[16384];
        int i = 0;
        while (i < maxBytes) {
            if (currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release < maxDurationMs) {
                int i2 = stream.read(bArr, 0, Math.min(16384, maxBytes - i));
                if (i2 < 0) {
                    break;
                }
                if (i2 > 0) {
                    byteArrayOutputStream.write(bArr, 0, i2);
                    i += i2;
                }
            } else {
                return null;
            }
        }
        if (i >= maxBytes) {
            return null;
        }
        return byteArrayOutputStream.toByteArray();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String extractFirstPlaylistCandidate(String masterManifest) {
        String str = masterManifest;
        Iterator<String> it = StringsKt.lines(str).iterator();
        boolean z = false;
        while (true) {
            Object obj = null;
            if (it.hasNext()) {
                String string = StringsKt.trim((CharSequence) it.next()).toString();
                if (string.length() != 0) {
                    if (StringsKt.startsWith(string, "#EXT-X-STREAM-INF", true)) {
                        z = true;
                    } else if (!StringsKt.startsWith$default(string, "#", false, 2, (Object) null) && z) {
                        return string;
                    }
                }
            } else {
                List<String> listLines = StringsKt.lines(str);
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLines, 10));
                Iterator<T> it2 = listLines.iterator();
                while (it2.hasNext()) {
                    arrayList.add(StringsKt.trim((CharSequence) it2.next()).toString());
                }
                for (Object obj2 : arrayList) {
                    String str2 = (String) obj2;
                    if (str2.length() > 0 && !StringsKt.startsWith$default(str2, "#", false, 2, (Object) null)) {
                        obj = obj2;
                        break;
                    }
                }
                return (String) obj;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String extractLastMediaSegmentUrl(String mediaManifest, String manifestUrl) {
        String str = (String) SequencesKt.lastOrNull(SequencesKt.filter(SequencesKt.map(CollectionsKt.asSequence(StringsKt.lines(mediaManifest)), new Function1() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelStreamHealthManager.extractLastMediaSegmentUrl$lambda$0((String) obj);
            }
        }), new Function1() { // from class: com.gunes.tv.ChannelStreamHealthManager$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(ChannelStreamHealthManager.extractLastMediaSegmentUrl$lambda$1((String) obj));
            }
        }));
        if (str == null) {
            return null;
        }
        return resolveRelativeUrl(manifestUrl, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String extractLastMediaSegmentUrl$lambda$0(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.trim((CharSequence) it).toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean extractLastMediaSegmentUrl$lambda$1(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return it.length() > 0 && !StringsKt.startsWith$default(it, "#", false, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String resolveRelativeUrl(String baseUrl, String target) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String str;
        String host;
        String str2;
        if (StringsKt.startsWith(target, "http://", true) || StringsKt.startsWith(target, "https://", true)) {
            return target;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            ChannelStreamHealthManager channelStreamHealthManager = this;
            objM11376constructorimpl = Result.m11376constructorimpl(new URI(baseUrl).resolve(target).toString());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
            if (StringsKt.startsWith$default(target, "/", false, 2, (Object) null)) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(new URI(baseUrl));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = null;
                }
                URI uri = (URI) objM11376constructorimpl2;
                if (uri != null && (host = uri.getHost()) != null && !StringsKt.isBlank(host)) {
                    if (uri.getPort() <= 0 || uri.getPort() == 80 || uri.getPort() == 443) {
                        str2 = "";
                    } else {
                        str2 = ":" + uri.getPort();
                    }
                    String scheme = uri.getScheme();
                    if (scheme == null) {
                        scheme = ProxyConfig.MATCH_HTTPS;
                    }
                    str = scheme + "://" + uri.getHost() + str2 + target;
                } else {
                    str = StringsKt.substringBeforeLast$default(baseUrl, "/", (String) null, 2, (Object) null) + target;
                }
            } else {
                str = StringsKt.substringBeforeLast$default(baseUrl, "/", (String) null, 2, (Object) null) + "/" + target;
            }
            objM11376constructorimpl = str;
        }
        return (String) objM11376constructorimpl;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void persistPreferredUrl(Context context, String channelKey, String url) {
        Context applicationContext;
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            ChannelStreamHealthManager channelStreamHealthManager = this;
            applicationContext.getSharedPreferences(PREFS_NAME, 0).edit().putString(KEY_PREFERRED_PREFIX + channelKey, url + "|" + System.currentTimeMillis()).apply();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final String loadPersistedPreferredUrl(Context context, String channelKey) {
        Context applicationContext;
        Object objM11376constructorimpl;
        int iLastIndexOf$default;
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            ChannelStreamHealthManager channelStreamHealthManager = this;
            SharedPreferences sharedPreferences = applicationContext.getSharedPreferences(PREFS_NAME, 0);
            String string = sharedPreferences.getString(KEY_PREFERRED_PREFIX + channelKey, null);
            if (string == null || (iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, '|', 0, false, 6, (Object) null)) <= 0) {
                return null;
            }
            String strSubstring = string.substring(0, iLastIndexOf$default);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            String string2 = StringsKt.trim((CharSequence) strSubstring).toString();
            String strSubstring2 = string.substring(iLastIndexOf$default + 1);
            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
            Long longOrNull = StringsKt.toLongOrNull(strSubstring2);
            if (longOrNull == null) {
                return null;
            }
            if (System.currentTimeMillis() - longOrNull.longValue() > PERSISTED_PREF_TTL_MS || string2.length() <= 0) {
                sharedPreferences.edit().remove(KEY_PREFERRED_PREFIX + channelKey).apply();
                string2 = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string2);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final void clearPersistedPreferredUrl(Context context, String channelKey) {
        Context applicationContext;
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            ChannelStreamHealthManager channelStreamHealthManager = this;
            applicationContext.getSharedPreferences(PREFS_NAME, 0).edit().remove(KEY_PREFERRED_PREFIX + channelKey).apply();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }
}
