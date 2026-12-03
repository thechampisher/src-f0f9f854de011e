package com.gunes.tv;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.SurfaceTexture;
import android.media.MediaFormat;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.LruCache;
import android.view.PixelCopy;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.TextureView;
import android.view.View;
import androidx.media3.common.Format;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.common.Timeline;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DataSpec;
import androidx.media3.datasource.DefaultDataSource;
import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.DefaultRenderersFactory;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.Renderer;
import androidx.media3.exoplayer.SeekParameters;
import androidx.media3.exoplayer.audio.AudioRendererEventListener;
import androidx.media3.exoplayer.audio.AudioSink;
import androidx.media3.exoplayer.audio.SilenceSkippingAudioProcessor;
import androidx.media3.exoplayer.dash.DashMediaSource;
import androidx.media3.exoplayer.hls.HlsMediaSource;
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector;
import androidx.media3.exoplayer.metadata.MetadataOutput;
import androidx.media3.exoplayer.source.MediaSource;
import androidx.media3.exoplayer.source.ProgressiveMediaSource;
import androidx.media3.exoplayer.text.TextOutput;
import androidx.media3.exoplayer.trackselection.DefaultTrackSelector;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy;
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy;
import androidx.media3.exoplayer.video.VideoFrameMetadataListener;
import androidx.media3.extractor.DefaultExtractorsFactory;
import androidx.media3.ui.PlayerView;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.sun.jna.Callback;
import io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.function.BiConsumer;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArrayDeque;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.ExecutorsKt;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: SeekThumbnailProvider.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000×\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b1\n\u0002\u0018\u0002\n\u0002\b#\n\u0002\u0018\u0002\n\u0002\b\t*\u0001M\b\u0007\u0018\u0000 ½\u00012\u00020\u0001:\u0004½\u0001¾\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0004\b\b\u0010\tJ\b\u0010Q\u001a\u00020\u001aH\u0002J,\u0010R\u001a\u00020\f2\b\u0010S\u001a\u0004\u0018\u00010$2\u001a\u0010T\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020'\u0012\u0004\u0012\u00020'0&\u0018\u00010\u000bJ\u000e\u0010U\u001a\u00020\f2\u0006\u0010V\u001a\u00020'J\u0006\u0010W\u001a\u00020\fJ\u0010\u0010X\u001a\u00020\f2\b\u0010Y\u001a\u0004\u0018\u000106JD\u0010Z\u001a\u00020\f2\u0006\u0010[\u001a\u00020\u00132\u0006\u0010\\\u001a\u0002032\u0014\u0010]\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001e2\u0006\u0010^\u001a\u00020\u001a2\u000e\b\u0002\u0010_\u001a\b\u0012\u0004\u0012\u00020`0\u0017J\u000e\u0010a\u001a\u00020\f2\u0006\u0010b\u001a\u00020'J\u0010\u0010c\u001a\u00020\f2\u0006\u0010V\u001a\u00020'H\u0002J\u0010\u0010d\u001a\u00020'2\u0006\u0010e\u001a\u00020'H\u0002J\b\u0010f\u001a\u00020\fH\u0002J\u000e\u0010g\u001a\u00020\f2\u0006\u0010e\u001a\u00020'J\u0006\u0010h\u001a\u00020\u001aJ\u0006\u0010i\u001a\u00020\u001aJ\u0006\u0010j\u001a\u00020\u001aJ\b\u0010k\u001a\u00020\u001aH\u0002J\u0010\u0010l\u001a\u00020\u001a2\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0010\u0010n\u001a\u00020\u001a2\u0006\u0010m\u001a\u00020\u0013H\u0002J\b\u0010o\u001a\u00020\u001aH\u0002J\u0010\u0010p\u001a\u0004\u0018\u00010\u00142\u0006\u0010e\u001a\u00020'J&\u0010q\u001a\u00020\f2\u0006\u0010r\u001a\u00020\u00132\u0016\b\u0002\u0010]\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001eJ\u001c\u0010s\u001a\u00020\f2\u0014\u0010]\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001eJ\u000e\u0010t\u001a\u00020\f2\u0006\u0010u\u001a\u00020\u0013J\u000e\u0010v\u001a\u00020\f2\u0006\u0010w\u001a\u00020\u0013J$\u0010x\u001a\u00020\f2\u0006\u0010e\u001a\u00020'2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f0FJ.\u0010x\u001a\u00020\f2\u0006\u0010e\u001a\u00020'2\b\b\u0002\u0010z\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f0FJ.\u0010{\u001a\u00020\f2\u0006\u0010e\u001a\u00020'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f0FH\u0002J\u0018\u0010}\u001a\u00020\f2\u0006\u0010~\u001a\u00020D2\u0006\u0010|\u001a\u00020DH\u0002J.\u0010\u007f\u001a\u00020\f2\u0006\u0010e\u001a\u00020'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f0FH\u0002J\u001a\u0010\u0080\u0001\u001a\u00020\f2\u0007\u0010\u0081\u0001\u001a\u00020\u00182\u0006\u0010|\u001a\u00020DH\u0002J/\u0010\u0082\u0001\u001a\u00020\f2\u0006\u0010e\u001a\u00020'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f0FH\u0002J8\u0010\u0083\u0001\u001a\u00020\f2\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u0084\u0001\u001a\u00020'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f0FH\u0002J\"\u0010\u0085\u0001\u001a\u00020\f2\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u0086\u0001\u001a\u00020'2\u0006\u0010|\u001a\u00020DH\u0002J\u001b\u0010\u0087\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\u0006\u0010e\u001a\u00020'H\u0002J\u0013\u0010\u0088\u0001\u001a\u0004\u0018\u00010,2\u0006\u0010m\u001a\u00020\u0013H\u0002J\t\u0010\u0089\u0001\u001a\u00020\fH\u0002J#\u0010\u008a\u0001\u001a\u00020\f2\u0007\u0010\u008b\u0001\u001a\u00020'2\u0006\u0010|\u001a\u00020D2\u0007\u0010\u008c\u0001\u001a\u00020\u001aH\u0002J\u001f\u0010\u008d\u0001\u001a\u0004\u0018\u00010\u00142\u0007\u0010\u008e\u0001\u001a\u00020'2\t\b\u0002\u0010\u008f\u0001\u001a\u00020'H\u0002J\t\u0010\u0090\u0001\u001a\u00020\u001aH\u0002J.\u0010\u0091\u0001\u001a\u00030\u0092\u00012\u0006\u0010m\u001a\u00020\u00132\u0006\u0010\\\u001a\u0002032\u0012\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00130\u001eH\u0002J\u0012\u0010\u0093\u0001\u001a\u00020\f2\u0007\u0010\u0094\u0001\u001a\u00020\u001aH\u0002J\u001b\u0010\u0095\u0001\u001a\u00020\f2\u0007\u0010\u0084\u0001\u001a\u00020'2\u0007\u0010\u0094\u0001\u001a\u00020\u001aH\u0002J\t\u0010\u0096\u0001\u001a\u00020\fH\u0002J\t\u0010\u0097\u0001\u001a\u00020\fH\u0002J\u0012\u0010\u0098\u0001\u001a\u00020\u001a2\u0007\u0010\u0099\u0001\u001a\u00020\u0014H\u0002J\t\u0010\u009a\u0001\u001a\u00020\fH\u0002J\u0007\u0010\u009b\u0001\u001a\u00020\fJ\u0018\u0010\u009c\u0001\u001a\b\u0012\u0004\u0012\u00020\u00180\u00172\u0007\u0010\u009d\u0001\u001a\u00020\u0013H\u0002J!\u0010\u009e\u0001\u001a\b\u0012\u0004\u0012\u00020\u00180\u00172\u0007\u0010\u009d\u0001\u001a\u00020\u00132\u0007\u0010\u009f\u0001\u001a\u00020\u0013H\u0002J&\u0010 \u0001\u001a\u0004\u0018\u00010\u00182\u0007\u0010¡\u0001\u001a\u00020\u00132\u0007\u0010¢\u0001\u001a\u00020'2\u0007\u0010£\u0001\u001a\u00020'H\u0002J\u0011\u0010¤\u0001\u001a\u00020\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u001a\u0010¥\u0001\u001a\u00020\u00132\u0006\u0010m\u001a\u00020\u00132\u0007\u0010¦\u0001\u001a\u00020\u0013H\u0002J\u0012\u0010§\u0001\u001a\u00020'2\u0007\u0010¨\u0001\u001a\u00020\u0013H\u0002J\u0013\u0010©\u0001\u001a\u0004\u0018\u00010\u00182\u0006\u0010e\u001a\u00020'H\u0002J\u001d\u0010ª\u0001\u001a\u0004\u0018\u00010\u00132\u0007\u0010«\u0001\u001a\u00020\u00132\u0007\u0010¬\u0001\u001a\u00020\u0013H\u0002J\u001e\u0010\u00ad\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\t\b\u0002\u0010®\u0001\u001a\u00020DH\u0002J\u001c\u0010¯\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\u0007\u0010®\u0001\u001a\u00020DH\u0002J\u001c\u0010°\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\u0007\u0010®\u0001\u001a\u00020DH\u0002J\u0013\u0010±\u0001\u001a\u0004\u0018\u00010\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0013\u0010²\u0001\u001a\u0004\u0018\u00010\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0013\u0010³\u0001\u001a\u0004\u0018\u00010\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0013\u0010´\u0001\u001a\u00020\f2\b\u0010µ\u0001\u001a\u00030¶\u0001H\u0002J8\u0010·\u0001\u001a\u0004\u0018\u00010\u00142\u0007\u0010¸\u0001\u001a\u00020\u00142\u0007\u0010¹\u0001\u001a\u00020D2\u0007\u0010º\u0001\u001a\u00020D2\u0007\u0010»\u0001\u001a\u00020D2\u0007\u0010¼\u0001\u001a\u00020DH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\"\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00140\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00140\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00180\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00130\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010!\u001a\b\u0012\u0004\u0012\u00020\u00130\"X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010%\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020'\u0012\u0004\u0012\u00020'0&\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000106X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u000108X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010<\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0004\n\u0002\u0010=R\u000e\u0010>\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010@\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0004\n\u0002\u0010=R\u0014\u0010A\u001a\b\u0012\u0004\u0012\u00020'0BX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020DX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010E\u001a\u0012\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\f\u0018\u00010FX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020'X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010H\u001a\u00060Ij\u0002`JX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010K\u001a\u00060Ij\u0002`JX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010L\u001a\u00020MX\u0082\u0004¢\u0006\u0004\n\u0002\u0010NR\u0012\u0010O\u001a\u00060Ij\u0002`JX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010P\u001a\u00060Ij\u0002`JX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006¿\u0001"}, d2 = {"Lcom/gunes/tv/SeekThumbnailProvider;", "", "context", "Landroid/content/Context;", "scope", "Lkotlinx/coroutines/CoroutineScope;", "dataSourceFactory", "Landroidx/media3/datasource/DataSource$Factory;", "<init>", "(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/datasource/DataSource$Factory;)V", "onLiveTextureFrameRendered", "Lkotlin/Function0;", "", "getOnLiveTextureFrameRendered", "()Lkotlin/jvm/functions/Function0;", "setOnLiveTextureFrameRendered", "(Lkotlin/jvm/functions/Function0;)V", "frameCache", "Landroid/util/LruCache;", "", "Landroid/graphics/Bitmap;", "spriteSheetCache", "thumbnailCues", "", "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;", "isVttLoaded", "", "isVttLoading", "vttBaseUrl", "requestHeaders", "", "thumbnailBaseUrl", "thumbnailUrlPattern", "activeDownloads", "", "mainPlayerView", "Landroidx/media3/ui/PlayerView;", "mainPlayerPositionSupplier", "Lkotlin/Pair;", "", "isPixelCopyInFlight", "localRetrieverDispatcher", "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;", "localMetadataRetriever", "Landroid/media/MediaMetadataRetriever;", "localRetrieverInitializedUrl", "isLocalRetrieverFailed", "mainHandler", "Landroid/os/Handler;", "currentMediaUrl", "currentMediaFormat", "Lcom/gunes/tv/MediaSourceType;", "isLiveStream", "previewTextureView", "Landroid/view/TextureView;", "previewPlayer", "Landroidx/media3/exoplayer/ExoPlayer;", "isExtractorPrepared", "isExtractorTimelineReady", "isExtractorFailed", "activeSeekBucketMs", "Ljava/lang/Long;", "isActiveSeekPrefetch", "hasCurrentSeekDispatchedFrame", "queuedSeekBucketMs", "prefetchQueueBuckets", "Lkotlin/collections/ArrayDeque;", "lastSeekDirection", "", "latestExtractorCallback", "Lkotlin/Function1;", "pendingPreWarmPositionMs", "preWarmRunnable", "Ljava/lang/Runnable;", "Lkotlinx/coroutines/Runnable;", "captureFrameRunnable", "backgroundSpiderRunnable", "com/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1", "Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;", "extractorSeekTimeoutRunnable", "idleReleaseExtractorRunnable", "isConstrainedMemoryDevice", "bindMainPlayerSource", "playerView", "positionSupplier", "onSeekSessionStarted", "startPositionMs", "onSeekSessionEnded", "bindPreviewTextureView", "textureView", "prepareForMedia", "mediaUrl", "format", "headers", "isLive", "externalSubtitles", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "schedulePreWarm", "currentPositionMs", "performPreWarm", "quantizeExtractorBucketMs", "positionMs", "runBackgroundSpiderTick", "captureMainPlayerSurfaceSnapshot", "canProvidePreview", "isUsingLiveTextureExtractor", "isAvailable", "isServerThumbnailAvailable", "isLocalFileMedia", ImagesContract.URL, "shouldUseFastLocalMetadataRetriever", "canUseLocalFrameExtractor", "getImmediateCachedOrNearestBitmap", "setThumbnailPattern", "baseUrl", "setRequestHeaders", "loadThumbnailTrack", "trackUrl", "loadFromMasterPlaylist", "masterPlaylistUrl", "requestThumbnail", Callback.METHOD_NAME, "seekDirection", "requestThumbnailByPattern", "direction", "prefetchPatternIndices", "centerIndex", "requestThumbnailByVtt", "prefetchVttCueAndNeighbors", "currentCue", "requestThumbnailByLocalExtractor", "requestThumbnailByLocalMetadataRetriever", "bucketMs", "prefetchLocalRetrieverBuckets", "centerBucketMs", "extractFrameWithMetadataRetriever", "ensureLocalMetadataRetriever", "releaseLocalRetriever", "enqueueLookaheadBuckets", "baseBucketMs", "includeBase", "findNearestCachedExtractorBitmap", "targetBucketMs", "maxDistanceMs", "ensureLocalExtractorInitialized", "buildExtractorMediaSource", "Landroidx/media3/exoplayer/source/MediaSource;", "scheduleExtractorTimeout", "isPrefetch", "performExtractorSeek", "captureCurrentExtractorFrame", "processNextQueuedExtractorSeek", "isBitmapNonEmpty", "bmp", "releaseExtractorOnly", "release", "parseWebVTT", FirebaseAnalytics.Param.CONTENT, "parseHlsImagePlaylist", "playlistUrl", "parseImageUrl", "urlLine", "startMs", "endMs", "resolveUrl", "resolveUrlWithBase", "baseUrlStr", "parseVttTimestamp", "timestamp", "findCueForPosition", "findThumbnailTrackUrl", "playlistContent", "masterUrl", "downloadBitmap", "sampleSize", "downloadBitmapViaCronet", "downloadBitmapViaHttp", "downloadText", "downloadTextViaDataSource", "downloadTextViaHttp", "applyRequestHeaders", "connection", "Ljava/net/HttpURLConnection;", "cropSpriteSheet", "src", "x", "y", "w", CmcdData.STREAMING_FORMAT_HLS, "Companion", "ThumbnailCue", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SeekThumbnailProvider {
    private static final long BACKGROUND_SPIDER_INITIAL_DELAY_MS = 6000;
    private static final long BACKGROUND_SPIDER_INTERVAL_MS = 2500;
    private static final int DOWNLOAD_TIMEOUT_MS = 3000;
    private static final int EXTRACTOR_BITMAP_HEIGHT = 144;
    private static final int EXTRACTOR_BITMAP_WIDTH = 256;
    private static final long EXTRACTOR_BUCKET_MS = 5000;
    private static final long EXTRACTOR_IDLE_RELEASE_MS = 12000;
    private static final long EXTRACTOR_PREFETCH_TIMEOUT_MS = 2400;
    private static final long EXTRACTOR_USER_SEEK_TIMEOUT_MS = 4200;
    private static final int FRAME_CACHE_SIZE = 160;
    private static final long PREWARM_DELAY_MS = 900;
    private static final int SPRITE_CACHE_SIZE = 8;
    private static final String TAG = "SeekThumbnail";
    private static final int THUMBNAIL_INTERVAL_SEC = 3;
    private static final int VTT_DOWNLOAD_TIMEOUT_MS = 5000;
    private final Set<String> activeDownloads;
    private Long activeSeekBucketMs;
    private final SeekThumbnailProvider$backgroundSpiderRunnable$1 backgroundSpiderRunnable;
    private final Runnable captureFrameRunnable;
    private final Context context;
    private MediaSourceType currentMediaFormat;
    private String currentMediaUrl;
    private final DataSource.Factory dataSourceFactory;
    private final Runnable extractorSeekTimeoutRunnable;
    private final LruCache<String, Bitmap> frameCache;
    private volatile boolean hasCurrentSeekDispatchedFrame;
    private final Runnable idleReleaseExtractorRunnable;
    private boolean isActiveSeekPrefetch;
    private boolean isExtractorFailed;
    private boolean isExtractorPrepared;
    private boolean isExtractorTimelineReady;
    private boolean isLiveStream;
    private boolean isLocalRetrieverFailed;
    private boolean isPixelCopyInFlight;
    private boolean isVttLoaded;
    private boolean isVttLoading;
    private int lastSeekDirection;
    private Function1<? super Bitmap, Unit> latestExtractorCallback;
    private MediaMetadataRetriever localMetadataRetriever;
    private final ExecutorCoroutineDispatcher localRetrieverDispatcher;
    private String localRetrieverInitializedUrl;
    private final Handler mainHandler;
    private Function0<Pair<Long, Long>> mainPlayerPositionSupplier;
    private PlayerView mainPlayerView;
    private Function0<Unit> onLiveTextureFrameRendered;
    private long pendingPreWarmPositionMs;
    private final Runnable preWarmRunnable;
    private final ArrayDeque<Long> prefetchQueueBuckets;
    private ExoPlayer previewPlayer;
    private TextureView previewTextureView;
    private Long queuedSeekBucketMs;
    private Map<String, String> requestHeaders;
    private final CoroutineScope scope;
    private final LruCache<String, Bitmap> spriteSheetCache;
    private String thumbnailBaseUrl;
    private List<ThumbnailCue> thumbnailCues;
    private String thumbnailUrlPattern;
    private String vttBaseUrl;
    public static final int $stable = 8;

    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[MediaSourceType.values().length];
            try {
                iArr[MediaSourceType.HLS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[MediaSourceType.DASH.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: Type inference failed for: r2v17, types: [com.gunes.tv.SeekThumbnailProvider$backgroundSpiderRunnable$1] */
    public SeekThumbnailProvider(Context context, CoroutineScope scope, DataSource.Factory factory) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(scope, "scope");
        this.context = context;
        this.scope = scope;
        this.dataSourceFactory = factory;
        this.frameCache = new LruCache<>(FRAME_CACHE_SIZE);
        this.spriteSheetCache = new LruCache<>(8);
        this.thumbnailCues = CollectionsKt.emptyList();
        this.vttBaseUrl = "";
        this.requestHeaders = MapsKt.emptyMap();
        Set<String> setSynchronizedSet = Collections.synchronizedSet(new LinkedHashSet());
        Intrinsics.checkNotNullExpressionValue(setSynchronizedSet, "synchronizedSet(...)");
        this.activeDownloads = setSynchronizedSet;
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda2
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return SeekThumbnailProvider.localRetrieverDispatcher$lambda$0(runnable);
            }
        });
        Intrinsics.checkNotNullExpressionValue(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor(...)");
        this.localRetrieverDispatcher = ExecutorsKt.from(executorServiceNewSingleThreadExecutor);
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.currentMediaFormat = MediaSourceType.UNKNOWN;
        this.isLiveStream = true;
        this.prefetchQueueBuckets = new ArrayDeque<>();
        this.lastSeekDirection = 1;
        this.preWarmRunnable = new Runnable() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SeekThumbnailProvider.preWarmRunnable$lambda$0(this.f$0);
            }
        };
        this.captureFrameRunnable = new Runnable() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.captureCurrentExtractorFrame();
            }
        };
        this.backgroundSpiderRunnable = new Runnable() { // from class: com.gunes.tv.SeekThumbnailProvider$backgroundSpiderRunnable$1
            @Override // java.lang.Runnable
            public void run() {
                boolean z;
                if (this.this$0.isLiveStream || this.this$0.currentMediaUrl == null) {
                    return;
                }
                try {
                    this.this$0.runBackgroundSpiderTick();
                    if (z) {
                        return;
                    }
                } finally {
                    if (!this.this$0.isLiveStream && this.this$0.currentMediaUrl != null) {
                        this.this$0.mainHandler.postDelayed(this, 2500L);
                    }
                }
            }
        };
        this.extractorSeekTimeoutRunnable = new Runnable() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                SeekThumbnailProvider.extractorSeekTimeoutRunnable$lambda$0(this.f$0);
            }
        };
        this.idleReleaseExtractorRunnable = new Runnable() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                SeekThumbnailProvider.idleReleaseExtractorRunnable$lambda$0(this.f$0);
            }
        };
    }

    public /* synthetic */ SeekThumbnailProvider(Context context, CoroutineScope coroutineScope, DataSource.Factory factory, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, coroutineScope, (i & 4) != 0 ? null : factory);
    }

    public final Function0<Unit> getOnLiveTextureFrameRendered() {
        return this.onLiveTextureFrameRendered;
    }

    public final void setOnLiveTextureFrameRendered(Function0<Unit> function0) {
        this.onLiveTextureFrameRendered = function0;
    }

    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u001d\b\u0082\b\u0018\u00002\u00020\u0001BQ\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\b\u0012\b\b\u0002\u0010\n\u001a\u00020\b\u0012\b\b\u0002\u0010\u000b\u001a\u00020\b\u0012\b\b\u0002\u0010\f\u001a\u00020\r¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0006HÆ\u0003J\t\u0010 \u001a\u00020\bHÆ\u0003J\t\u0010!\u001a\u00020\bHÆ\u0003J\t\u0010\"\u001a\u00020\bHÆ\u0003J\t\u0010#\u001a\u00020\bHÆ\u0003J\t\u0010$\u001a\u00020\rHÆ\u0003JY\u0010%\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\b2\b\b\u0002\u0010\n\u001a\u00020\b2\b\b\u0002\u0010\u000b\u001a\u00020\b2\b\b\u0002\u0010\f\u001a\u00020\rHÆ\u0001J\u0013\u0010&\u001a\u00020\r2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020\bHÖ\u0001J\t\u0010)\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0016R\u0011\u0010\n\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0016R\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u001aR\u0011\u0010\u001b\u001a\u00020\u00068F¢\u0006\u0006\u001a\u0004\b\u001c\u0010\u0014¨\u0006*"}, d2 = {"Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;", "", "startMs", "", "endMs", "imageUrl", "", "cropX", "", "cropY", "cropW", "cropH", "isSpriteSheet", "", "<init>", "(JJLjava/lang/String;IIIIZ)V", "getStartMs", "()J", "getEndMs", "getImageUrl", "()Ljava/lang/String;", "getCropX", "()I", "getCropY", "getCropW", "getCropH", "()Z", "cacheKey", "getCacheKey", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class ThumbnailCue {
        private final int cropH;
        private final int cropW;
        private final int cropX;
        private final int cropY;
        private final long endMs;
        private final String imageUrl;
        private final boolean isSpriteSheet;
        private final long startMs;

        public static /* synthetic */ ThumbnailCue copy$default(ThumbnailCue thumbnailCue, long j, long j2, String str, int i, int i2, int i3, int i4, boolean z, int i5, Object obj) {
            if ((i5 & 1) != 0) {
                j = thumbnailCue.startMs;
            }
            long j3 = j;
            if ((i5 & 2) != 0) {
                j2 = thumbnailCue.endMs;
            }
            return thumbnailCue.copy(j3, j2, (i5 & 4) != 0 ? thumbnailCue.imageUrl : str, (i5 & 8) != 0 ? thumbnailCue.cropX : i, (i5 & 16) != 0 ? thumbnailCue.cropY : i2, (i5 & 32) != 0 ? thumbnailCue.cropW : i3, (i5 & 64) != 0 ? thumbnailCue.cropH : i4, (i5 & 128) != 0 ? thumbnailCue.isSpriteSheet : z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getStartMs() {
            return this.startMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getEndMs() {
            return this.endMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getImageUrl() {
            return this.imageUrl;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getCropX() {
            return this.cropX;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getCropY() {
            return this.cropY;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getCropW() {
            return this.cropW;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final int getCropH() {
            return this.cropH;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final boolean getIsSpriteSheet() {
            return this.isSpriteSheet;
        }

        public final ThumbnailCue copy(long startMs, long endMs, String imageUrl, int cropX, int cropY, int cropW, int cropH, boolean isSpriteSheet) {
            Intrinsics.checkNotNullParameter(imageUrl, "imageUrl");
            return new ThumbnailCue(startMs, endMs, imageUrl, cropX, cropY, cropW, cropH, isSpriteSheet);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ThumbnailCue)) {
                return false;
            }
            ThumbnailCue thumbnailCue = (ThumbnailCue) other;
            return this.startMs == thumbnailCue.startMs && this.endMs == thumbnailCue.endMs && Intrinsics.areEqual(this.imageUrl, thumbnailCue.imageUrl) && this.cropX == thumbnailCue.cropX && this.cropY == thumbnailCue.cropY && this.cropW == thumbnailCue.cropW && this.cropH == thumbnailCue.cropH && this.isSpriteSheet == thumbnailCue.isSpriteSheet;
        }

        public int hashCode() {
            return (((((((((((((Long.hashCode(this.startMs) * 31) + Long.hashCode(this.endMs)) * 31) + this.imageUrl.hashCode()) * 31) + Integer.hashCode(this.cropX)) * 31) + Integer.hashCode(this.cropY)) * 31) + Integer.hashCode(this.cropW)) * 31) + Integer.hashCode(this.cropH)) * 31) + Boolean.hashCode(this.isSpriteSheet);
        }

        public String toString() {
            return "ThumbnailCue(startMs=" + this.startMs + ", endMs=" + this.endMs + ", imageUrl=" + this.imageUrl + ", cropX=" + this.cropX + ", cropY=" + this.cropY + ", cropW=" + this.cropW + ", cropH=" + this.cropH + ", isSpriteSheet=" + this.isSpriteSheet + ")";
        }

        public ThumbnailCue(long j, long j2, String imageUrl, int i, int i2, int i3, int i4, boolean z) {
            Intrinsics.checkNotNullParameter(imageUrl, "imageUrl");
            this.startMs = j;
            this.endMs = j2;
            this.imageUrl = imageUrl;
            this.cropX = i;
            this.cropY = i2;
            this.cropW = i3;
            this.cropH = i4;
            this.isSpriteSheet = z;
        }

        public /* synthetic */ ThumbnailCue(long j, long j2, String str, int i, int i2, int i3, int i4, boolean z, int i5, DefaultConstructorMarker defaultConstructorMarker) {
            this(j, j2, str, (i5 & 8) != 0 ? 0 : i, (i5 & 16) != 0 ? 0 : i2, (i5 & 32) != 0 ? 0 : i3, (i5 & 64) != 0 ? 0 : i4, (i5 & 128) != 0 ? false : z);
        }

        public final long getStartMs() {
            return this.startMs;
        }

        public final long getEndMs() {
            return this.endMs;
        }

        public final String getImageUrl() {
            return this.imageUrl;
        }

        public final int getCropX() {
            return this.cropX;
        }

        public final int getCropY() {
            return this.cropY;
        }

        public final int getCropW() {
            return this.cropW;
        }

        public final int getCropH() {
            return this.cropH;
        }

        public final boolean isSpriteSheet() {
            return this.isSpriteSheet;
        }

        public final String getCacheKey() {
            if (!this.isSpriteSheet) {
                return this.imageUrl;
            }
            return this.imageUrl + "#" + this.cropX + "," + this.cropY + "," + this.cropW + "," + this.cropH;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Thread localRetrieverDispatcher$lambda$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "SeekLocalRetriever");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void preWarmRunnable$lambda$0(SeekThumbnailProvider seekThumbnailProvider) {
        seekThumbnailProvider.performPreWarm(seekThumbnailProvider.pendingPreWarmPositionMs);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void extractorSeekTimeoutRunnable$lambda$0(SeekThumbnailProvider seekThumbnailProvider) {
        Long l = seekThumbnailProvider.activeSeekBucketMs;
        if (l != null) {
            Log.w(TAG, "⏱️ Keyframe yakalama zaman aşımı (" + l + "ms, prefetch=" + seekThumbnailProvider.isActiveSeekPrefetch + "), sıradaki hedefe geçiliyor");
            seekThumbnailProvider.activeSeekBucketMs = null;
            seekThumbnailProvider.isActiveSeekPrefetch = false;
            SharedPlaybackSegmentCache.INSTANCE.setPreviewSeekActive(false);
            seekThumbnailProvider.processNextQueuedExtractorSeek();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void idleReleaseExtractorRunnable$lambda$0(SeekThumbnailProvider seekThumbnailProvider) {
        if (!SharedPlaybackSegmentCache.INSTANCE.isUserSeeking() && seekThumbnailProvider.activeSeekBucketMs == null && seekThumbnailProvider.queuedSeekBucketMs == null) {
            seekThumbnailProvider.releaseExtractorOnly();
        }
    }

    private final boolean isConstrainedMemoryDevice() {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            SeekThumbnailProvider seekThumbnailProvider = this;
            Object systemService = this.context.getSystemService("activity");
            ActivityManager activityManager = systemService instanceof ActivityManager ? (ActivityManager) systemService : null;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(activityManager != null && activityManager.isLowRamDevice()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue() || MainActivity.INSTANCE.isTvDevice(this.context);
    }

    public final void bindMainPlayerSource(PlayerView playerView, Function0<Pair<Long, Long>> positionSupplier) {
        this.mainPlayerView = playerView;
        this.mainPlayerPositionSupplier = positionSupplier;
    }

    public final void onSeekSessionStarted(long startPositionMs) {
        this.mainHandler.removeCallbacks(this.idleReleaseExtractorRunnable);
        SharedPlaybackSegmentCache.INSTANCE.setUserSeeking(true);
        if (this.isLiveStream) {
            return;
        }
        captureMainPlayerSurfaceSnapshot(startPositionMs);
    }

    public final void onSeekSessionEnded() {
        SharedPlaybackSegmentCache.INSTANCE.setUserSeeking(false);
        if (!isConstrainedMemoryDevice() || this.previewPlayer == null) {
            return;
        }
        this.mainHandler.removeCallbacks(this.idleReleaseExtractorRunnable);
        this.mainHandler.postDelayed(this.idleReleaseExtractorRunnable, 12000L);
    }

    public final void bindPreviewTextureView(final TextureView textureView) {
        ExoPlayer exoPlayer;
        this.previewTextureView = textureView;
        if (textureView != null) {
            textureView.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() { // from class: com.gunes.tv.SeekThumbnailProvider.bindPreviewTextureView.1
                @Override // android.view.TextureView.SurfaceTextureListener
                public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
                    Intrinsics.checkNotNullParameter(surface, "surface");
                    return true;
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int width, int height) {
                    Intrinsics.checkNotNullParameter(surface, "surface");
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureAvailable(SurfaceTexture surface, int width, int height) {
                    Intrinsics.checkNotNullParameter(surface, "surface");
                    ExoPlayer exoPlayer2 = SeekThumbnailProvider.this.previewPlayer;
                    if (exoPlayer2 != null) {
                        exoPlayer2.setVideoTextureView(textureView);
                    }
                    if (SeekThumbnailProvider.this.activeSeekBucketMs != null) {
                        SeekThumbnailProvider.this.mainHandler.post(SeekThumbnailProvider.this.captureFrameRunnable);
                    }
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureUpdated(SurfaceTexture surface) {
                    Intrinsics.checkNotNullParameter(surface, "surface");
                    if (SeekThumbnailProvider.this.activeSeekBucketMs == null || !SeekThumbnailProvider.this.hasCurrentSeekDispatchedFrame) {
                        return;
                    }
                    SeekThumbnailProvider.this.mainHandler.removeCallbacks(SeekThumbnailProvider.this.captureFrameRunnable);
                    SeekThumbnailProvider.this.captureCurrentExtractorFrame();
                }
            });
            if (!textureView.isAvailable() || (exoPlayer = this.previewPlayer) == null) {
                return;
            }
            exoPlayer.setVideoTextureView(textureView);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void prepareForMedia$default(SeekThumbnailProvider seekThumbnailProvider, String str, MediaSourceType mediaSourceType, Map map, boolean z, List list, int i, Object obj) {
        if ((i & 16) != 0) {
            list = CollectionsKt.emptyList();
        }
        seekThumbnailProvider.prepareForMedia(str, mediaSourceType, map, z, list);
    }

    public final void prepareForMedia(String mediaUrl, MediaSourceType format, Map<String, String> headers, boolean isLive, List<IframeVideoExtractor.ExtractedSubtitle> externalSubtitles) {
        Intrinsics.checkNotNullParameter(mediaUrl, "mediaUrl");
        Intrinsics.checkNotNullParameter(format, "format");
        Intrinsics.checkNotNullParameter(externalSubtitles, "externalSubtitles");
        String string = StringsKt.trim((CharSequence) mediaUrl).toString();
        boolean z = Intrinsics.areEqual(string, this.currentMediaUrl) && isLive == this.isLiveStream && format == this.currentMediaFormat;
        setRequestHeaders(headers);
        Object obj = null;
        if (!z) {
            this.mainHandler.removeCallbacks(this.preWarmRunnable);
            this.mainHandler.removeCallbacks(this.backgroundSpiderRunnable);
            SharedPlaybackSegmentCache.INSTANCE.clearVodHlsSegmentStartTimes();
            releaseExtractorOnly();
            releaseLocalRetriever();
            this.frameCache.evictAll();
            this.spriteSheetCache.evictAll();
            this.thumbnailCues = CollectionsKt.emptyList();
            this.isVttLoaded = false;
            this.isVttLoading = false;
            this.activeDownloads.clear();
            this.thumbnailBaseUrl = null;
            this.thumbnailUrlPattern = null;
        }
        this.currentMediaUrl = string;
        this.currentMediaFormat = format;
        this.isLiveStream = isLive;
        this.isExtractorFailed = false;
        this.isLocalRetrieverFailed = false;
        for (Object obj2 : externalSubtitles) {
            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = (IframeVideoExtractor.ExtractedSubtitle) obj2;
            String lowerCase = extractedSubtitle.getUrl().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String lowerCase2 = extractedSubtitle.getLabel().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            String lowerCase3 = extractedSubtitle.getLanguage().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
            if (!Intrinsics.areEqual(lowerCase3, "thumbnails") && !Intrinsics.areEqual(lowerCase2, "thumbnails")) {
                String str = lowerCase;
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                    String str2 = lowerCase2;
                    if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "thumb", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sprite", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "preview", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "storyboard", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "thumb", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sprite", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "storyboard", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "preview", false, 2, (Object) null)) {
                    }
                }
            }
            obj = obj2;
        }
        IframeVideoExtractor.ExtractedSubtitle extractedSubtitle2 = (IframeVideoExtractor.ExtractedSubtitle) obj;
        if (extractedSubtitle2 != null && !this.isVttLoaded && !this.isVttLoading) {
            Log.i(TAG, "🎞️ Harici WebVTT thumbnail/sprite izi bulundu ve yükleniyor: " + extractedSubtitle2.getUrl());
            loadThumbnailTrack(extractedSubtitle2.getUrl());
        }
        this.mainHandler.removeCallbacks(this.idleReleaseExtractorRunnable);
    }

    public final void schedulePreWarm(long currentPositionMs) {
        if (this.isLiveStream) {
            return;
        }
        this.pendingPreWarmPositionMs = RangesKt.coerceAtLeast(currentPositionMs, 0L);
        this.mainHandler.removeCallbacks(this.preWarmRunnable);
        this.mainHandler.postDelayed(this.preWarmRunnable, PREWARM_DELAY_MS);
        this.mainHandler.removeCallbacks(this.backgroundSpiderRunnable);
        this.mainHandler.postDelayed(this.backgroundSpiderRunnable, BACKGROUND_SPIDER_INITIAL_DELAY_MS);
    }

    private final void performPreWarm(long startPositionMs) {
        if (this.isLiveStream) {
            return;
        }
        captureMainPlayerSurfaceSnapshot(startPositionMs);
        if (this.isVttLoaded && !this.thumbnailCues.isEmpty()) {
            ThumbnailCue thumbnailCueFindCueForPosition = findCueForPosition(startPositionMs);
            if (thumbnailCueFindCueForPosition == null) {
                thumbnailCueFindCueForPosition = (ThumbnailCue) CollectionsKt.firstOrNull((List) this.thumbnailCues);
            }
            if (thumbnailCueFindCueForPosition != null) {
                prefetchVttCueAndNeighbors(thumbnailCueFindCueForPosition, 1);
                return;
            }
            return;
        }
        if (this.thumbnailUrlPattern != null) {
            prefetchPatternIndices((int) ((startPositionMs / ((long) 1000)) / ((long) 3)), 1);
            return;
        }
        String str = this.currentMediaUrl;
        if (str == null) {
            return;
        }
        if (shouldUseFastLocalMetadataRetriever(str)) {
            prefetchLocalRetrieverBuckets(str, (startPositionMs / 5000) * 5000, 1);
        } else if (!isConstrainedMemoryDevice() && canUseLocalFrameExtractor() && ensureLocalExtractorInitialized()) {
            enqueueLookaheadBuckets(quantizeExtractorBucketMs(startPositionMs), 1, true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final long quantizeExtractorBucketMs(long positionMs) {
        Long lSnapToHlsSegmentStartMs;
        String str;
        String str2;
        long jCoerceAtLeast = RangesKt.coerceAtLeast(positionMs, 0L);
        return ((this.currentMediaFormat == MediaSourceType.HLS || (((str = this.currentMediaUrl) != null && StringsKt.contains((CharSequence) str, (CharSequence) ".m3u8", true)) || ((str2 = this.currentMediaUrl) != null && StringsKt.contains((CharSequence) str2, (CharSequence) ".php", true)))) && (lSnapToHlsSegmentStartMs = SharedPlaybackSegmentCache.INSTANCE.snapToHlsSegmentStartMs(jCoerceAtLeast)) != null) ? lSnapToHlsSegmentStartMs.longValue() : (jCoerceAtLeast / 5000) * 5000;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void runBackgroundSpiderTick() {
        Function0<Pair<Long, Long>> function0;
        Pair<Long, Long> pairInvoke;
        String str;
        if (this.isLiveStream || SharedPlaybackSegmentCache.INSTANCE.isUserSeeking() || (function0 = this.mainPlayerPositionSupplier) == null || (pairInvoke = function0.invoke()) == null) {
            return;
        }
        long jLongValue = pairInvoke.component1().longValue();
        long jLongValue2 = pairInvoke.component2().longValue();
        if (jLongValue < 0 || jLongValue2 <= 0 || jLongValue2 == -9223372036854775807L) {
            return;
        }
        captureMainPlayerSurfaceSnapshot(jLongValue);
        if (isServerThumbnailAvailable() || (str = this.currentMediaUrl) == null) {
            return;
        }
        long jQuantizeExtractorBucketMs = quantizeExtractorBucketMs(jLongValue);
        if (shouldUseFastLocalMetadataRetriever(str)) {
            prefetchLocalRetrieverBuckets(str, jQuantizeExtractorBucketMs, 1);
            return;
        }
        if (jLongValue > 0 && !isConstrainedMemoryDevice() && canUseLocalFrameExtractor() && ensureLocalExtractorInitialized() && this.activeSeekBucketMs == null && this.queuedSeekBucketMs == null) {
            int[] iArr = {10, 20, 30, 45, -10, -20, 60};
            for (int i = 0; i < 7; i++) {
                long jQuantizeExtractorBucketMs2 = quantizeExtractorBucketMs(RangesKt.coerceIn((((long) iArr[i]) * 1000) + jLongValue, 0L, jLongValue2));
                if (this.frameCache.get("local_" + jQuantizeExtractorBucketMs2) == null && !this.prefetchQueueBuckets.contains(Long.valueOf(jQuantizeExtractorBucketMs2))) {
                    this.prefetchQueueBuckets.addLast(Long.valueOf(jQuantizeExtractorBucketMs2));
                    if (this.prefetchQueueBuckets.size() >= 3) {
                        break;
                    }
                }
            }
            if (this.activeSeekBucketMs == null && this.queuedSeekBucketMs == null && !this.prefetchQueueBuckets.isEmpty()) {
                processNextQueuedExtractorSeek();
            }
        }
    }

    public final void captureMainPlayerSurfaceSnapshot(long positionMs) {
        PlayerView playerView;
        View videoSurfaceView;
        SurfaceHolder holder;
        Surface surface;
        final SeekThumbnailProvider seekThumbnailProvider;
        Object objM11376constructorimpl;
        if (!this.isLiveStream && positionMs >= 0 && !this.isPixelCopyInFlight) {
            final long j = (positionMs / 5000) * 5000;
            final long jQuantizeExtractorBucketMs = quantizeExtractorBucketMs(positionMs);
            final String str = "local_" + j;
            Bitmap bitmap = this.frameCache.get(str);
            if (bitmap == null || bitmap.isRecycled()) {
                bitmap = null;
            }
            if (bitmap == null && (playerView = this.mainPlayerView) != null && (videoSurfaceView = playerView.getVideoSurfaceView()) != null && videoSurfaceView.getWidth() > 0 && videoSurfaceView.getHeight() > 0 && videoSurfaceView.isShown()) {
                if (videoSurfaceView instanceof TextureView) {
                    if (((TextureView) videoSurfaceView).isAvailable()) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            SeekThumbnailProvider seekThumbnailProvider2 = this;
                            objM11376constructorimpl = Result.m11376constructorimpl(((TextureView) videoSurfaceView).getBitmap(256, EXTRACTOR_BITMAP_HEIGHT));
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                        Bitmap bitmap2 = (Bitmap) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                        if (bitmap2 != null && isBitmapNonEmpty(bitmap2)) {
                            this.frameCache.put(str, bitmap2);
                            if (jQuantizeExtractorBucketMs != j) {
                                if (this.frameCache.get("local_" + jQuantizeExtractorBucketMs) == null) {
                                    this.frameCache.put("local_" + jQuantizeExtractorBucketMs, bitmap2);
                                }
                            }
                        }
                    }
                } else if ((videoSurfaceView instanceof SurfaceView) && (holder = ((SurfaceView) videoSurfaceView).getHolder()) != null && (surface = holder.getSurface()) != null && surface.isValid()) {
                    final Bitmap bitmapCreateBitmap = Bitmap.createBitmap(256, EXTRACTOR_BITMAP_HEIGHT, Bitmap.Config.ARGB_8888);
                    Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
                    this.isPixelCopyInFlight = true;
                    try {
                        seekThumbnailProvider = this;
                        try {
                            PixelCopy.request((SurfaceView) videoSurfaceView, bitmapCreateBitmap, new PixelCopy.OnPixelCopyFinishedListener() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda8
                                @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
                                public final void onPixelCopyFinished(int i) {
                                    SeekThumbnailProvider.captureMainPlayerSurfaceSnapshot$lambda$2(this.f$0, bitmapCreateBitmap, str, jQuantizeExtractorBucketMs, j, i);
                                }
                            }, seekThumbnailProvider.mainHandler);
                        } catch (Exception unused) {
                            seekThumbnailProvider.isPixelCopyInFlight = false;
                        }
                    } catch (Exception unused2) {
                        seekThumbnailProvider = this;
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void captureMainPlayerSurfaceSnapshot$lambda$2(SeekThumbnailProvider seekThumbnailProvider, Bitmap bitmap, String str, long j, long j2, int i) {
        seekThumbnailProvider.isPixelCopyInFlight = false;
        if (i == 0 && seekThumbnailProvider.isBitmapNonEmpty(bitmap)) {
            seekThumbnailProvider.frameCache.put(str, bitmap);
            if (j != j2) {
                if (seekThumbnailProvider.frameCache.get("local_" + j) == null) {
                    seekThumbnailProvider.frameCache.put("local_" + j, bitmap);
                }
            }
        }
    }

    public final boolean canProvidePreview() {
        String str;
        if (isServerThumbnailAvailable()) {
            return true;
        }
        if (this.isLiveStream || (str = this.currentMediaUrl) == null || StringsKt.isBlank(str)) {
            return canUseLocalFrameExtractor();
        }
        return true;
    }

    public final boolean isUsingLiveTextureExtractor() {
        return !isServerThumbnailAvailable() && canUseLocalFrameExtractor();
    }

    public final boolean isAvailable() {
        return isServerThumbnailAvailable();
    }

    private final boolean isServerThumbnailAvailable() {
        if (this.thumbnailUrlPattern == null) {
            return this.isVttLoaded && !this.thumbnailCues.isEmpty();
        }
        return true;
    }

    private final boolean isLocalFileMedia(String url) {
        return StringsKt.startsWith(url, "file://", true) || StringsKt.startsWith(url, "content://", true);
    }

    private final boolean shouldUseFastLocalMetadataRetriever(String url) {
        if (!this.isLocalRetrieverFailed && isLocalFileMedia(url)) {
            String lowerCase = url.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (this.currentMediaFormat != MediaSourceType.HLS && !StringsKt.endsWith$default(lowerCase, ".m3u8", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".ts", false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }

    private final boolean canUseLocalFrameExtractor() {
        String str;
        if (this.isLiveStream || (str = this.currentMediaUrl) == null) {
            return false;
        }
        if (isLocalFileMedia(str)) {
            return (this.isExtractorFailed && this.isLocalRetrieverFailed) ? false : true;
        }
        if (this.isExtractorFailed) {
            return false;
        }
        return StringsKt.startsWith(str, "http://", true) || StringsKt.startsWith(str, "https://", true);
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00aa  */
    public final Bitmap getImmediateCachedOrNearestBitmap(long positionMs) {
        SeekThumbnailProvider seekThumbnailProvider;
        ThumbnailCue thumbnailCueFindCueForPosition;
        Bitmap bitmap;
        long jCoerceAtLeast = RangesKt.coerceAtLeast(positionMs, 0L);
        if (this.thumbnailUrlPattern != null) {
            int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((jCoerceAtLeast / ((long) 1000)) / ((long) 3)), 1);
            String str = this.thumbnailUrlPattern;
            Intrinsics.checkNotNull(str);
            Bitmap bitmap2 = this.frameCache.get(StringsKt.replace$default(str, "{INDEX}", String.valueOf(iCoerceAtLeast), false, 4, (Object) null));
            if (bitmap2 != null) {
                if (bitmap2.isRecycled()) {
                    bitmap2 = null;
                }
                if (bitmap2 != null) {
                    return bitmap2;
                }
            }
        }
        if (!this.isVttLoaded || this.thumbnailCues.isEmpty() || (thumbnailCueFindCueForPosition = findCueForPosition(jCoerceAtLeast)) == null) {
            seekThumbnailProvider = this;
        } else {
            Bitmap bitmap3 = this.frameCache.get(thumbnailCueFindCueForPosition.getCacheKey());
            if (bitmap3 != null) {
                if (bitmap3.isRecycled()) {
                    bitmap3 = null;
                }
                if (bitmap3 != null) {
                    return bitmap3;
                }
            }
            if (!thumbnailCueFindCueForPosition.isSpriteSheet() || (bitmap = this.spriteSheetCache.get(thumbnailCueFindCueForPosition.getImageUrl())) == null || bitmap.isRecycled()) {
                seekThumbnailProvider = this;
            } else {
                seekThumbnailProvider = this;
                Bitmap bitmapCropSpriteSheet = seekThumbnailProvider.cropSpriteSheet(bitmap, thumbnailCueFindCueForPosition.getCropX(), thumbnailCueFindCueForPosition.getCropY(), thumbnailCueFindCueForPosition.getCropW(), thumbnailCueFindCueForPosition.getCropH());
                if (bitmapCropSpriteSheet != null) {
                    seekThumbnailProvider.frameCache.put(thumbnailCueFindCueForPosition.getCacheKey(), bitmapCropSpriteSheet);
                    return bitmapCropSpriteSheet;
                }
            }
        }
        long jQuantizeExtractorBucketMs = quantizeExtractorBucketMs(jCoerceAtLeast);
        Bitmap bitmap4 = seekThumbnailProvider.frameCache.get("local_" + jQuantizeExtractorBucketMs);
        if (bitmap4 != null) {
            if (bitmap4.isRecycled()) {
                bitmap4 = null;
            }
            if (bitmap4 != null) {
                return bitmap4;
            }
        }
        Bitmap bitmap5 = seekThumbnailProvider.frameCache.get("local_" + ((jCoerceAtLeast / 5000) * 5000));
        if (bitmap5 != null) {
            Bitmap bitmap6 = bitmap5.isRecycled() ? null : bitmap5;
            if (bitmap6 != null) {
                return bitmap6;
            }
        }
        return findNearestCachedExtractorBitmap(jQuantizeExtractorBucketMs, 120000L);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void setThumbnailPattern$default(SeekThumbnailProvider seekThumbnailProvider, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = null;
        }
        seekThumbnailProvider.setThumbnailPattern(str, map);
    }

    public final void setThumbnailPattern(String baseUrl, Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        setRequestHeaders(headers);
        this.thumbnailBaseUrl = baseUrl;
        String str = baseUrl + "/main/thumbnail-{INDEX}-v1-a1.jpg";
        this.thumbnailUrlPattern = str;
        Log.i(TAG, "✅ Thumbnail pattern set edildi: " + str);
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C06701(baseUrl, this, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$setThumbnailPattern$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$setThumbnailPattern$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06701 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $baseUrl;
        int label;
        final /* synthetic */ SeekThumbnailProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06701(String str, SeekThumbnailProvider seekThumbnailProvider, Continuation<? super C06701> continuation) {
            super(2, continuation);
            this.$baseUrl = str;
            this.this$0 = seekThumbnailProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06701(this.$baseUrl, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06701) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String str = this.$baseUrl + "/main/thumbnail-1-v1-a1.jpg";
            Bitmap bitmapDownloadBitmap = this.this$0.downloadBitmap(str, 2);
            if (bitmapDownloadBitmap != null) {
                this.this$0.frameCache.put(str, bitmapDownloadBitmap);
                this.this$0.prefetchPatternIndices(1, 1);
            } else {
                String str2 = this.$baseUrl + "/main/thumbnail-1-a1.jpg";
                Bitmap bitmapDownloadBitmap2 = this.this$0.downloadBitmap(str2, 2);
                if (bitmapDownloadBitmap2 != null) {
                    this.this$0.thumbnailUrlPattern = this.$baseUrl + "/main/thumbnail-{INDEX}-a1.jpg";
                    this.this$0.frameCache.put(str2, bitmapDownloadBitmap2);
                    this.this$0.prefetchPatternIndices(1, 1);
                } else {
                    Log.w(SeekThumbnailProvider.TAG, "🧪 Sunucu pattern testi başarısız, diğer katmanlar kullanılacak");
                    this.this$0.thumbnailUrlPattern = null;
                }
            }
            return Unit.INSTANCE;
        }
    }

    public final void loadThumbnailTrack(String trackUrl) {
        Intrinsics.checkNotNullParameter(trackUrl, "trackUrl");
        if (this.isVttLoading || this.isVttLoaded) {
            return;
        }
        this.isVttLoading = true;
        this.vttBaseUrl = StringsKt.substringBeforeLast$default(trackUrl, "/", (String) null, 2, (Object) null) + "/";
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C06621(trackUrl, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1", f = "SeekThumbnailProvider.kt", i = {0, 0, 0, 1, 2}, l = {657, 667, 670}, m = "invokeSuspend", n = {FirebaseAnalytics.Param.CONTENT, "trimmed", "cues", FirebaseAnalytics.Param.CONTENT, "e"}, s = {"L$0", "L$1", "L$2", "L$0", "L$0"}, v = 1)
    static final class C06621 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $trackUrl;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06621(String str, Continuation<? super C06621> continuation) {
            super(2, continuation);
            this.$trackUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SeekThumbnailProvider.this.new C06621(this.$trackUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06621) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:30:0x00c9, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SeekThumbnailProvider.C06621.AnonymousClass2(r10.this$0, null), r10) == r0) goto L35;
         */
        /* JADX WARN: Code restructure failed: missing block: B:34:0x00ef, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SeekThumbnailProvider.C06621.AnonymousClass3(r10.this$0, null), r10) == r0) goto L35;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                Method dump skipped, instruction units count: 245
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SeekThumbnailProvider.C06621.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01611 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<ThumbnailCue> $cues;
            final /* synthetic */ String $trackUrl;
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01611(SeekThumbnailProvider seekThumbnailProvider, List<ThumbnailCue> list, String str, Continuation<? super C01611> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
                this.$cues = list;
                this.$trackUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01611(this.this$0, this.$cues, this.$trackUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01611) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.thumbnailCues = this.$cues;
                this.this$0.isVttLoaded = !this.$cues.isEmpty();
                this.this$0.isVttLoading = false;
                Log.d(SeekThumbnailProvider.TAG, "✅ Thumbnail track yüklendi: " + this.$cues.size() + " cue (" + this.$trackUrl + ")");
                ThumbnailCue thumbnailCue = (ThumbnailCue) CollectionsKt.firstOrNull((List) this.$cues);
                if (thumbnailCue == null) {
                    return null;
                }
                this.this$0.prefetchVttCueAndNeighbors(thumbnailCue, 1);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1$2", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(SeekThumbnailProvider seekThumbnailProvider, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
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
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.isVttLoading = false;
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadThumbnailTrack$1$3", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(SeekThumbnailProvider seekThumbnailProvider, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, continuation);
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
                this.this$0.isVttLoading = false;
                return Unit.INSTANCE;
            }
        }
    }

    public final void loadFromMasterPlaylist(String masterPlaylistUrl) {
        Intrinsics.checkNotNullParameter(masterPlaylistUrl, "masterPlaylistUrl");
        if (this.isVttLoading || this.isVttLoaded) {
            return;
        }
        this.isVttLoading = true;
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C06611(masterPlaylistUrl, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1", f = "SeekThumbnailProvider.kt", i = {0, 0, 1, 1, 2, 3}, l = {688, 693, 696, 699}, m = "invokeSuspend", n = {FirebaseAnalytics.Param.CONTENT, "thumbnailUrl", FirebaseAnalytics.Param.CONTENT, "thumbnailUrl", FirebaseAnalytics.Param.CONTENT, "e"}, s = {"L$0", "L$1", "L$0", "L$1", "L$0", "L$0"}, v = 1)
    static final class C06611 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $masterPlaylistUrl;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06611(String str, Continuation<? super C06611> continuation) {
            super(2, continuation);
            this.$masterPlaylistUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SeekThumbnailProvider.this.new C06611(this.$masterPlaylistUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06611) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:27:0x00b7, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SeekThumbnailProvider.C06611.AnonymousClass3(r8.this$0, null), r8) == r0) goto L32;
         */
        /* JADX WARN: Code restructure failed: missing block: B:31:0x00db, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SeekThumbnailProvider.C06611.AnonymousClass4(r8.this$0, null), r8) == r0) goto L32;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                Method dump skipped, instruction units count: 225
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SeekThumbnailProvider.C06611.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01601 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $thumbnailUrl;
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01601(SeekThumbnailProvider seekThumbnailProvider, String str, Continuation<? super C01601> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
                this.$thumbnailUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01601(this.this$0, this.$thumbnailUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01601) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.isVttLoading = false;
                    this.this$0.loadThumbnailTrack(this.$thumbnailUrl);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$2", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(SeekThumbnailProvider seekThumbnailProvider, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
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
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.isVttLoading = false;
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$3", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(SeekThumbnailProvider seekThumbnailProvider, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, continuation);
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
                this.this$0.isVttLoading = false;
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$loadFromMasterPlaylist$1$4", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(SeekThumbnailProvider seekThumbnailProvider, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, continuation);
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
                this.this$0.isVttLoading = false;
                return Unit.INSTANCE;
            }
        }
    }

    public final void requestThumbnail(long positionMs, Function1<? super Bitmap, Unit> callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        requestThumbnail(positionMs, 1, callback);
    }

    public static /* synthetic */ void requestThumbnail$default(SeekThumbnailProvider seekThumbnailProvider, long j, int i, Function1 function1, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 1;
        }
        seekThumbnailProvider.requestThumbnail(j, i, function1);
    }

    public final void requestThumbnail(long positionMs, int seekDirection, Function1<? super Bitmap, Unit> callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        long jCoerceAtLeast = RangesKt.coerceAtLeast(positionMs, 0L);
        if (seekDirection != 0) {
            this.lastSeekDirection = seekDirection > 0 ? 1 : -1;
        }
        if (this.thumbnailUrlPattern != null) {
            requestThumbnailByPattern(jCoerceAtLeast, this.lastSeekDirection, callback);
            return;
        }
        if (this.isVttLoaded && !this.thumbnailCues.isEmpty()) {
            requestThumbnailByVtt(jCoerceAtLeast, this.lastSeekDirection, callback);
        } else if (canUseLocalFrameExtractor()) {
            requestThumbnailByLocalExtractor(jCoerceAtLeast, this.lastSeekDirection, callback);
        } else {
            callback.invoke(null);
        }
    }

    private final void requestThumbnailByPattern(long positionMs, int direction, Function1<? super Bitmap, Unit> callback) {
        String str = this.thumbnailUrlPattern;
        if (str == null) {
            callback.invoke(null);
            return;
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((positionMs / ((long) 1000)) / ((long) 3)), 1);
        String strReplace$default = StringsKt.replace$default(str, "{INDEX}", String.valueOf(iCoerceAtLeast), false, 4, (Object) null);
        Bitmap bitmap = this.frameCache.get(strReplace$default);
        if (bitmap != null && !bitmap.isRecycled()) {
            callback.invoke(bitmap);
            prefetchPatternIndices(iCoerceAtLeast, direction);
            return;
        }
        prefetchPatternIndices(iCoerceAtLeast, direction);
        if (this.activeDownloads.contains(strReplace$default)) {
            return;
        }
        this.activeDownloads.add(strReplace$default);
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C06681(strReplace$default, iCoerceAtLeast, callback, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByPattern$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByPattern$1", f = "SeekThumbnailProvider.kt", i = {0, 0, 0}, l = {771}, m = "invokeSuspend", n = {"$this$launch", "bitmap", "finalBitmap"}, s = {"L$0", "L$1", "L$2"}, v = 1)
    static final class C06681 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function1<Bitmap, Unit> $callback;
        final /* synthetic */ int $index;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06681(String str, int i, Function1<? super Bitmap, Unit> function1, Continuation<? super C06681> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$index = i;
            this.$callback = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06681 c06681 = SeekThumbnailProvider.this.new C06681(this.$url, this.$index, this.$callback, continuation);
            c06681.L$0 = obj;
            return c06681;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06681) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Bitmap bitmapDownloadBitmap;
            String str;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Bitmap bitmapDownloadBitmap2 = SeekThumbnailProvider.this.downloadBitmap(this.$url, 2);
                if (bitmapDownloadBitmap2 == null) {
                    SeekThumbnailProvider seekThumbnailProvider = SeekThumbnailProvider.this;
                    int i2 = this.$index;
                    String str2 = seekThumbnailProvider.thumbnailBaseUrl;
                    if (str2 != null) {
                        str = str2 + "/main/thumbnail-" + i2 + "-a1.jpg";
                    } else {
                        str = null;
                    }
                    bitmapDownloadBitmap = str != null ? seekThumbnailProvider.downloadBitmap(str, 2) : null;
                } else {
                    bitmapDownloadBitmap = bitmapDownloadBitmap2;
                }
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(bitmapDownloadBitmap2);
                this.L$2 = SpillingKt.nullOutSpilledVariable(bitmapDownloadBitmap);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new C01631(SeekThumbnailProvider.this, this.$url, bitmapDownloadBitmap, this.$callback, null), this) == coroutine_suspended) {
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

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByPattern$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByPattern$1$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01631 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Function1<Bitmap, Unit> $callback;
            final /* synthetic */ Bitmap $finalBitmap;
            final /* synthetic */ String $url;
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            C01631(SeekThumbnailProvider seekThumbnailProvider, String str, Bitmap bitmap, Function1<? super Bitmap, Unit> function1, Continuation<? super C01631> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
                this.$url = str;
                this.$finalBitmap = bitmap;
                this.$callback = function1;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01631(this.this$0, this.$url, this.$finalBitmap, this.$callback, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01631) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.activeDownloads.remove(this.$url);
                    if (this.$finalBitmap != null) {
                        this.this$0.frameCache.put(this.$url, this.$finalBitmap);
                    }
                    this.$callback.invoke(this.$finalBitmap);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void prefetchPatternIndices(int centerIndex, int direction) {
        String str = this.thumbnailUrlPattern;
        if (str == null) {
            return;
        }
        int i = direction >= 0 ? 1 : -1;
        for (int i2 = 1; i2 < 4; i2++) {
            String strReplace$default = StringsKt.replace$default(str, "{INDEX}", String.valueOf(RangesKt.coerceAtLeast(centerIndex + (i * i2), 1)), false, 4, (Object) null);
            if (this.frameCache.get(strReplace$default) == null && !this.activeDownloads.contains(strReplace$default)) {
                this.activeDownloads.add(strReplace$default);
                BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C06641(strReplace$default, null), 2, null);
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$prefetchPatternIndices$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$prefetchPatternIndices$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06641 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $nextUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06641(String str, Continuation<? super C06641> continuation) {
            super(2, continuation);
            this.$nextUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SeekThumbnailProvider.this.new C06641(this.$nextUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06641) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                Bitmap bitmapDownloadBitmap = SeekThumbnailProvider.this.downloadBitmap(this.$nextUrl, 2);
                SeekThumbnailProvider.this.activeDownloads.remove(this.$nextUrl);
                if (bitmapDownloadBitmap != null) {
                    SeekThumbnailProvider.this.frameCache.put(this.$nextUrl, bitmapDownloadBitmap);
                }
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    private final void requestThumbnailByVtt(long positionMs, int direction, Function1<? super Bitmap, Unit> callback) {
        SeekThumbnailProvider seekThumbnailProvider;
        Bitmap bitmap;
        ThumbnailCue thumbnailCueFindCueForPosition = findCueForPosition(positionMs);
        if (thumbnailCueFindCueForPosition == null) {
            callback.invoke(null);
            return;
        }
        String cacheKey = thumbnailCueFindCueForPosition.getCacheKey();
        Bitmap bitmap2 = this.frameCache.get(cacheKey);
        if (bitmap2 != null && !bitmap2.isRecycled()) {
            callback.invoke(bitmap2);
            prefetchVttCueAndNeighbors(thumbnailCueFindCueForPosition, direction);
            return;
        }
        if (!thumbnailCueFindCueForPosition.isSpriteSheet() || (bitmap = this.spriteSheetCache.get(thumbnailCueFindCueForPosition.getImageUrl())) == null || bitmap.isRecycled()) {
            seekThumbnailProvider = this;
        } else {
            Bitmap bitmapCropSpriteSheet = cropSpriteSheet(bitmap, thumbnailCueFindCueForPosition.getCropX(), thumbnailCueFindCueForPosition.getCropY(), thumbnailCueFindCueForPosition.getCropW(), thumbnailCueFindCueForPosition.getCropH());
            seekThumbnailProvider = this;
            if (bitmapCropSpriteSheet != null) {
                seekThumbnailProvider.frameCache.put(cacheKey, bitmapCropSpriteSheet);
                callback.invoke(bitmapCropSpriteSheet);
                prefetchVttCueAndNeighbors(thumbnailCueFindCueForPosition, direction);
                return;
            }
        }
        if (seekThumbnailProvider.activeDownloads.contains(thumbnailCueFindCueForPosition.getImageUrl())) {
            return;
        }
        seekThumbnailProvider.activeDownloads.add(thumbnailCueFindCueForPosition.getImageUrl());
        BuildersKt__Builders_commonKt.launch$default(seekThumbnailProvider.scope, Dispatchers.getIO(), null, new C06691(thumbnailCueFindCueForPosition, seekThumbnailProvider, cacheKey, callback, direction, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1", f = "SeekThumbnailProvider.kt", i = {0, 0, 0, 1}, l = {841, 850}, m = "invokeSuspend", n = {"rawBitmap", "finalBitmap", "sampleSize", "e"}, s = {"L$0", "L$1", "I$0", "L$0"}, v = 1)
    static final class C06691 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function1<Bitmap, Unit> $callback;
        final /* synthetic */ ThumbnailCue $cue;
        final /* synthetic */ int $direction;
        final /* synthetic */ String $tileKey;
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ SeekThumbnailProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06691(ThumbnailCue thumbnailCue, SeekThumbnailProvider seekThumbnailProvider, String str, Function1<? super Bitmap, Unit> function1, int i, Continuation<? super C06691> continuation) {
            super(2, continuation);
            this.$cue = thumbnailCue;
            this.this$0 = seekThumbnailProvider;
            this.$tileKey = str;
            this.$callback = function1;
            this.$direction = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06691(this.$cue, this.this$0, this.$tileKey, this.$callback, this.$direction, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06691) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:24:0x00b2, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SeekThumbnailProvider.C06691.C01641(r17.this$0, r17.$cue, r12, r17.$tileKey, r17.$callback, r17.$direction, null), r17) == r2) goto L29;
         */
        /* JADX WARN: Code restructure failed: missing block: B:28:0x00db, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SeekThumbnailProvider.C06691.AnonymousClass2(r17.this$0, r17.$cue, r17.$callback, null), r17) == r2) goto L29;
         */
        /* JADX WARN: Code restructure failed: missing block: B:29:0x00dd, code lost:
        
            return r2;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 225
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SeekThumbnailProvider.C06691.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01641 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Function1<Bitmap, Unit> $callback;
            final /* synthetic */ ThumbnailCue $cue;
            final /* synthetic */ int $direction;
            final /* synthetic */ Bitmap $finalBitmap;
            final /* synthetic */ String $tileKey;
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            C01641(SeekThumbnailProvider seekThumbnailProvider, ThumbnailCue thumbnailCue, Bitmap bitmap, String str, Function1<? super Bitmap, Unit> function1, int i, Continuation<? super C01641> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
                this.$cue = thumbnailCue;
                this.$finalBitmap = bitmap;
                this.$tileKey = str;
                this.$callback = function1;
                this.$direction = i;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01641(this.this$0, this.$cue, this.$finalBitmap, this.$tileKey, this.$callback, this.$direction, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01641) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.activeDownloads.remove(this.$cue.getImageUrl());
                    if (this.$finalBitmap != null) {
                        this.this$0.frameCache.put(this.$tileKey, this.$finalBitmap);
                    }
                    this.$callback.invoke(this.$finalBitmap);
                    this.this$0.prefetchVttCueAndNeighbors(this.$cue, this.$direction);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1$2", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Function1<Bitmap, Unit> $callback;
            final /* synthetic */ ThumbnailCue $cue;
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            AnonymousClass2(SeekThumbnailProvider seekThumbnailProvider, ThumbnailCue thumbnailCue, Function1<? super Bitmap, Unit> function1, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
                this.$cue = thumbnailCue;
                this.$callback = function1;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$cue, this.$callback, continuation);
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
                    this.this$0.activeDownloads.remove(this.$cue.getImageUrl());
                    this.$callback.invoke(null);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void prefetchVttCueAndNeighbors(ThumbnailCue currentCue, int direction) {
        int iIndexOf = this.thumbnailCues.indexOf(currentCue);
        if (iIndexOf < 0) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C06651(iIndexOf, direction >= 0 ? 1 : -1, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$prefetchVttCueAndNeighbors$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$prefetchVttCueAndNeighbors$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06651 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $dir;
        final /* synthetic */ int $idx;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06651(int i, int i2, Continuation<? super C06651> continuation) {
            super(2, continuation);
            this.$idx = i;
            this.$dir = i2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06651 c06651 = SeekThumbnailProvider.this.new C06651(this.$idx, this.$dir, continuation);
            c06651.L$0 = obj;
            return c06651;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06651) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Bitmap bitmapCropSpriteSheet;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            for (int i = 1; i < 5; i++) {
                ThumbnailCue thumbnailCue = (ThumbnailCue) CollectionsKt.getOrNull(SeekThumbnailProvider.this.thumbnailCues, this.$idx + (this.$dir * i));
                if (thumbnailCue != null && SeekThumbnailProvider.this.frameCache.get(thumbnailCue.getCacheKey()) == null) {
                    if (thumbnailCue.isSpriteSheet()) {
                        Bitmap bitmap = (Bitmap) SeekThumbnailProvider.this.spriteSheetCache.get(thumbnailCue.getImageUrl());
                        if (bitmap == null) {
                            SeekThumbnailProvider seekThumbnailProvider = SeekThumbnailProvider.this;
                            if (seekThumbnailProvider.activeDownloads.contains(thumbnailCue.getImageUrl())) {
                                bitmap = null;
                            } else {
                                seekThumbnailProvider.activeDownloads.add(thumbnailCue.getImageUrl());
                                Bitmap bitmapDownloadBitmap = seekThumbnailProvider.downloadBitmap(thumbnailCue.getImageUrl(), 1);
                                seekThumbnailProvider.activeDownloads.remove(thumbnailCue.getImageUrl());
                                if (bitmapDownloadBitmap != null) {
                                    seekThumbnailProvider.spriteSheetCache.put(thumbnailCue.getImageUrl(), bitmapDownloadBitmap);
                                }
                                bitmap = bitmapDownloadBitmap;
                            }
                        }
                        Bitmap bitmap2 = bitmap;
                        if (bitmap2 != null && !bitmap2.isRecycled() && (bitmapCropSpriteSheet = SeekThumbnailProvider.this.cropSpriteSheet(bitmap2, thumbnailCue.getCropX(), thumbnailCue.getCropY(), thumbnailCue.getCropW(), thumbnailCue.getCropH())) != null) {
                        }
                    } else if (!SeekThumbnailProvider.this.activeDownloads.contains(thumbnailCue.getImageUrl())) {
                        SeekThumbnailProvider.this.activeDownloads.add(thumbnailCue.getImageUrl());
                        Bitmap bitmapDownloadBitmap2 = SeekThumbnailProvider.this.downloadBitmap(thumbnailCue.getImageUrl(), 2);
                        SeekThumbnailProvider.this.activeDownloads.remove(thumbnailCue.getImageUrl());
                        if (bitmapDownloadBitmap2 != null) {
                            SeekThumbnailProvider.this.frameCache.put(thumbnailCue.getCacheKey(), bitmapDownloadBitmap2);
                        }
                    }
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void requestThumbnailByLocalExtractor(long positionMs, int direction, Function1<? super Bitmap, Unit> callback) {
        long jQuantizeExtractorBucketMs = quantizeExtractorBucketMs(positionMs);
        long j = (positionMs / 5000) * 5000;
        Bitmap bitmap = this.frameCache.get("local_" + jQuantizeExtractorBucketMs);
        if (bitmap == null) {
            bitmap = this.frameCache.get("local_" + j);
        }
        if (bitmap != null && !bitmap.isRecycled()) {
            callback.invoke(bitmap);
            String str = this.currentMediaUrl;
            if (str != null && shouldUseFastLocalMetadataRetriever(str)) {
                prefetchLocalRetrieverBuckets(str, jQuantizeExtractorBucketMs, direction);
                return;
            } else {
                enqueueLookaheadBuckets(jQuantizeExtractorBucketMs, direction, false);
                return;
            }
        }
        Bitmap bitmapFindNearestCachedExtractorBitmap = findNearestCachedExtractorBitmap(jQuantizeExtractorBucketMs, SilenceSkippingAudioProcessor.DEFAULT_MINIMUM_SILENCE_DURATION_US);
        if (bitmapFindNearestCachedExtractorBitmap != null) {
            callback.invoke(bitmapFindNearestCachedExtractorBitmap);
        }
        this.latestExtractorCallback = callback;
        String str2 = this.currentMediaUrl;
        if (str2 == null) {
            return;
        }
        if (shouldUseFastLocalMetadataRetriever(str2)) {
            requestThumbnailByLocalMetadataRetriever(str2, jQuantizeExtractorBucketMs, direction, callback);
            return;
        }
        if (ensureLocalExtractorInitialized()) {
            this.prefetchQueueBuckets.clear();
            List<Long> adjacentHlsSegmentStartsMs = SharedPlaybackSegmentCache.INSTANCE.getAdjacentHlsSegmentStartsMs(jQuantizeExtractorBucketMs, direction, 3);
            if (adjacentHlsSegmentStartsMs.isEmpty()) {
                long j2 = direction >= 0 ? 1L : -1L;
                for (int i = 1; i < 4; i++) {
                    long jQuantizeExtractorBucketMs2 = quantizeExtractorBucketMs(RangesKt.coerceAtLeast((((long) i) * j2 * 10000) + jQuantizeExtractorBucketMs, 0L));
                    if (jQuantizeExtractorBucketMs2 != jQuantizeExtractorBucketMs) {
                        if (this.frameCache.get("local_" + jQuantizeExtractorBucketMs2) == null && !this.prefetchQueueBuckets.contains(Long.valueOf(jQuantizeExtractorBucketMs2))) {
                            this.prefetchQueueBuckets.addLast(Long.valueOf(jQuantizeExtractorBucketMs2));
                        }
                    }
                }
            } else {
                Iterator<Long> it = adjacentHlsSegmentStartsMs.iterator();
                while (it.hasNext()) {
                    long jLongValue = it.next().longValue();
                    if (this.frameCache.get("local_" + jLongValue) == null && !this.prefetchQueueBuckets.contains(Long.valueOf(jLongValue))) {
                        this.prefetchQueueBuckets.addLast(Long.valueOf(jLongValue));
                    }
                }
            }
            Long l = this.activeSeekBucketMs;
            if (l == null) {
                performExtractorSeek(jQuantizeExtractorBucketMs, false);
                return;
            }
            if (this.isActiveSeekPrefetch && (l == null || l.longValue() != jQuantizeExtractorBucketMs)) {
                performExtractorSeek(jQuantizeExtractorBucketMs, false);
                return;
            }
            Long l2 = this.activeSeekBucketMs;
            if (l2 != null && l2.longValue() == jQuantizeExtractorBucketMs) {
                return;
            }
            this.queuedSeekBucketMs = Long.valueOf(jQuantizeExtractorBucketMs);
        }
    }

    private final void requestThumbnailByLocalMetadataRetriever(String url, long bucketMs, int direction, Function1<? super Bitmap, Unit> callback) {
        String str = "local_" + bucketMs;
        if (this.activeDownloads.contains(str)) {
            return;
        }
        this.activeDownloads.add(str);
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.localRetrieverDispatcher, null, new C06671(url, bucketMs, str, direction, callback, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1", f = "SeekThumbnailProvider.kt", i = {0}, l = {980}, m = "invokeSuspend", n = {"bmp"}, s = {"L$0"}, v = 1)
    static final class C06671 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $bucketMs;
        final /* synthetic */ String $cacheKey;
        final /* synthetic */ Function1<Bitmap, Unit> $callback;
        final /* synthetic */ int $direction;
        final /* synthetic */ String $url;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06671(String str, long j, String str2, int i, Function1<? super Bitmap, Unit> function1, Continuation<? super C06671> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$bucketMs = j;
            this.$cacheKey = str2;
            this.$direction = i;
            this.$callback = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SeekThumbnailProvider.this.new C06671(this.$url, this.$bucketMs, this.$cacheKey, this.$direction, this.$callback, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06671) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Bitmap bitmapExtractFrameWithMetadataRetriever = SeekThumbnailProvider.this.extractFrameWithMetadataRetriever(this.$url, this.$bucketMs);
                this.L$0 = SpillingKt.nullOutSpilledVariable(bitmapExtractFrameWithMetadataRetriever);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new C01621(SeekThumbnailProvider.this, this.$cacheKey, bitmapExtractFrameWithMetadataRetriever, this.$url, this.$bucketMs, this.$direction, this.$callback, null), this) == coroutine_suspended) {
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

        /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01621 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Bitmap $bmp;
            final /* synthetic */ long $bucketMs;
            final /* synthetic */ String $cacheKey;
            final /* synthetic */ Function1<Bitmap, Unit> $callback;
            final /* synthetic */ int $direction;
            final /* synthetic */ String $url;
            int label;
            final /* synthetic */ SeekThumbnailProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            C01621(SeekThumbnailProvider seekThumbnailProvider, String str, Bitmap bitmap, String str2, long j, int i, Function1<? super Bitmap, Unit> function1, Continuation<? super C01621> continuation) {
                super(2, continuation);
                this.this$0 = seekThumbnailProvider;
                this.$cacheKey = str;
                this.$bmp = bitmap;
                this.$url = str2;
                this.$bucketMs = j;
                this.$direction = i;
                this.$callback = function1;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01621(this.this$0, this.$cacheKey, this.$bmp, this.$url, this.$bucketMs, this.$direction, this.$callback, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01621) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.activeDownloads.remove(this.$cacheKey);
                    if (this.$bmp != null) {
                        this.this$0.frameCache.put(this.$cacheKey, this.$bmp);
                        Function1 function1 = this.this$0.latestExtractorCallback;
                        if (function1 != null) {
                            function1.invoke(this.$bmp);
                        }
                        this.this$0.prefetchLocalRetrieverBuckets(this.$url, this.$bucketMs, this.$direction);
                    } else {
                        Log.i(SeekThumbnailProvider.TAG, "🔄 Yerel dosya için ExoPlayer Keyframe Extractor'a geçiliyor: " + this.$url);
                        this.this$0.isLocalRetrieverFailed = true;
                        this.this$0.releaseLocalRetriever();
                        this.this$0.requestThumbnailByLocalExtractor(this.$bucketMs, this.$direction, this.$callback);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void prefetchLocalRetrieverBuckets(String url, long centerBucketMs, int direction) {
        SeekThumbnailProvider seekThumbnailProvider = this;
        if (seekThumbnailProvider.isLocalRetrieverFailed) {
            return;
        }
        long j = direction >= 0 ? 1L : -1L;
        int i = 1;
        while (i < 4) {
            long jCoerceAtLeast = RangesKt.coerceAtLeast(centerBucketMs + (((long) i) * j * 5000), 0L);
            String str = "local_" + jCoerceAtLeast;
            if (seekThumbnailProvider.frameCache.get(str) == null && !seekThumbnailProvider.activeDownloads.contains(str)) {
                seekThumbnailProvider.activeDownloads.add(str);
                BuildersKt__Builders_commonKt.launch$default(seekThumbnailProvider.scope, seekThumbnailProvider.localRetrieverDispatcher, null, seekThumbnailProvider.new C06631(url, jCoerceAtLeast, str, null), 2, null);
            }
            i++;
            seekThumbnailProvider = this;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$prefetchLocalRetrieverBuckets$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$prefetchLocalRetrieverBuckets$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06631 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $key;
        final /* synthetic */ long $nextBucket;
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06631(String str, long j, String str2, Continuation<? super C06631> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$nextBucket = j;
            this.$key = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SeekThumbnailProvider.this.new C06631(this.$url, this.$nextBucket, this.$key, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06631) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                Bitmap bitmapExtractFrameWithMetadataRetriever = SeekThumbnailProvider.this.extractFrameWithMetadataRetriever(this.$url, this.$nextBucket);
                SeekThumbnailProvider.this.activeDownloads.remove(this.$key);
                if (bitmapExtractFrameWithMetadataRetriever != null) {
                    SeekThumbnailProvider.this.frameCache.put(this.$key, bitmapExtractFrameWithMetadataRetriever);
                }
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Bitmap extractFrameWithMetadataRetriever(String url, long positionMs) {
        Bitmap scaledFrameAtTime;
        try {
            MediaMetadataRetriever mediaMetadataRetrieverEnsureLocalMetadataRetriever = ensureLocalMetadataRetriever(url);
            if (mediaMetadataRetrieverEnsureLocalMetadataRetriever == null) {
                return null;
            }
            long jCoerceAtLeast = 1000 * RangesKt.coerceAtLeast(positionMs, 0L);
            if (Build.VERSION.SDK_INT >= 27) {
                scaledFrameAtTime = mediaMetadataRetrieverEnsureLocalMetadataRetriever.getScaledFrameAtTime(jCoerceAtLeast, 2, 256, EXTRACTOR_BITMAP_HEIGHT);
            } else {
                Bitmap frameAtTime = mediaMetadataRetrieverEnsureLocalMetadataRetriever.getFrameAtTime(jCoerceAtLeast, 2);
                if (frameAtTime != null) {
                    Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(frameAtTime, 256, EXTRACTOR_BITMAP_HEIGHT, true);
                    Intrinsics.checkNotNullExpressionValue(bitmapCreateScaledBitmap, "createScaledBitmap(...)");
                    if (bitmapCreateScaledBitmap != frameAtTime) {
                        frameAtTime.recycle();
                    }
                    scaledFrameAtTime = bitmapCreateScaledBitmap;
                } else {
                    scaledFrameAtTime = null;
                }
            }
            if (scaledFrameAtTime == null || !isBitmapNonEmpty(scaledFrameAtTime)) {
                return null;
            }
            return scaledFrameAtTime;
        } catch (Exception e) {
            Log.w(TAG, "MediaMetadataRetriever kare çıkarma uyarısı: " + e.getMessage());
            return null;
        }
    }

    private final MediaMetadataRetriever ensureLocalMetadataRetriever(String url) {
        if (this.localMetadataRetriever != null && Intrinsics.areEqual(this.localRetrieverInitializedUrl, url)) {
            return this.localMetadataRetriever;
        }
        releaseLocalRetriever();
        try {
            MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
            Uri uri = Uri.parse(url);
            if (StringsKt.equals(uri.getScheme(), FirebaseAnalytics.Param.CONTENT, true)) {
                mediaMetadataRetriever.setDataSource(this.context, uri);
            } else {
                String path = uri.getPath();
                if (path == null) {
                    path = StringsKt.removePrefix(url, (CharSequence) "file://");
                }
                mediaMetadataRetriever.setDataSource(path);
            }
            this.localMetadataRetriever = mediaMetadataRetriever;
            this.localRetrieverInitializedUrl = url;
            return mediaMetadataRetriever;
        } catch (Exception e) {
            Log.w(TAG, "MediaMetadataRetriever başlatılamadı (" + url + "): " + e.getMessage());
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void releaseLocalRetriever() {
        MediaMetadataRetriever mediaMetadataRetriever = this.localMetadataRetriever;
        this.localMetadataRetriever = null;
        this.localRetrieverInitializedUrl = null;
        if (mediaMetadataRetriever != null) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.localRetrieverDispatcher, null, new C06661(mediaMetadataRetriever, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$releaseLocalRetriever$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SeekThumbnailProvider$releaseLocalRetriever$1", f = "SeekThumbnailProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06661 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MediaMetadataRetriever $existing;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06661(MediaMetadataRetriever mediaMetadataRetriever, Continuation<? super C06661> continuation) {
            super(2, continuation);
            this.$existing = mediaMetadataRetriever;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06661 c06661 = new C06661(this.$existing, continuation);
            c06661.L$0 = obj;
            return c06661;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06661) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            MediaMetadataRetriever mediaMetadataRetriever = this.$existing;
            try {
                Result.Companion companion = Result.INSTANCE;
                mediaMetadataRetriever.release();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            return Unit.INSTANCE;
        }
    }

    private final void enqueueLookaheadBuckets(long baseBucketMs, int direction, boolean includeBase) {
        if (ensureLocalExtractorInitialized()) {
            long jQuantizeExtractorBucketMs = quantizeExtractorBucketMs(baseBucketMs);
            if (includeBase) {
                if (this.frameCache.get("local_" + jQuantizeExtractorBucketMs) == null && !this.prefetchQueueBuckets.contains(Long.valueOf(jQuantizeExtractorBucketMs))) {
                    this.prefetchQueueBuckets.addLast(Long.valueOf(jQuantizeExtractorBucketMs));
                }
            }
            List<Long> adjacentHlsSegmentStartsMs = SharedPlaybackSegmentCache.INSTANCE.getAdjacentHlsSegmentStartsMs(jQuantizeExtractorBucketMs, direction, 3);
            if (adjacentHlsSegmentStartsMs.isEmpty()) {
                long j = direction >= 0 ? 1L : -1L;
                for (int i = 1; i < 4; i++) {
                    long jQuantizeExtractorBucketMs2 = quantizeExtractorBucketMs(RangesKt.coerceAtLeast((((long) i) * j * 10000) + jQuantizeExtractorBucketMs, 0L));
                    if (jQuantizeExtractorBucketMs2 != jQuantizeExtractorBucketMs) {
                        if (this.frameCache.get("local_" + jQuantizeExtractorBucketMs2) == null && !this.prefetchQueueBuckets.contains(Long.valueOf(jQuantizeExtractorBucketMs2))) {
                            this.prefetchQueueBuckets.addLast(Long.valueOf(jQuantizeExtractorBucketMs2));
                        }
                    }
                }
            } else {
                Iterator<Long> it = adjacentHlsSegmentStartsMs.iterator();
                while (it.hasNext()) {
                    long jLongValue = it.next().longValue();
                    if (this.frameCache.get("local_" + jLongValue) == null && !this.prefetchQueueBuckets.contains(Long.valueOf(jLongValue))) {
                        this.prefetchQueueBuckets.addLast(Long.valueOf(jLongValue));
                    }
                }
            }
            if (this.activeSeekBucketMs == null && this.queuedSeekBucketMs == null) {
                processNextQueuedExtractorSeek();
            }
        }
    }

    static /* synthetic */ Bitmap findNearestCachedExtractorBitmap$default(SeekThumbnailProvider seekThumbnailProvider, long j, long j2, int i, Object obj) {
        if ((i & 2) != 0) {
            j2 = 40000;
        }
        return seekThumbnailProvider.findNearestCachedExtractorBitmap(j, j2);
    }

    private final Bitmap findNearestCachedExtractorBitmap(long targetBucketMs, long maxDistanceMs) {
        Long longOrNull;
        Map<String, Bitmap> mapSnapshot = this.frameCache.snapshot();
        Intrinsics.checkNotNull(mapSnapshot);
        long j = Long.MAX_VALUE;
        Bitmap bitmap = null;
        for (Map.Entry<String, Bitmap> entry : mapSnapshot.entrySet()) {
            String key = entry.getKey();
            Bitmap value = entry.getValue();
            Intrinsics.checkNotNull(key);
            if (StringsKt.startsWith$default(key, "local_", false, 2, (Object) null) && !value.isRecycled() && (longOrNull = StringsKt.toLongOrNull(StringsKt.removePrefix(key, (CharSequence) "local_"))) != null) {
                long jAbs = Math.abs(longOrNull.longValue() - targetBucketMs);
                if (jAbs <= maxDistanceMs && jAbs < j) {
                    bitmap = value;
                    j = jAbs;
                }
            }
        }
        return bitmap;
    }

    private final boolean ensureLocalExtractorInitialized() {
        String str;
        if (this.previewPlayer != null && this.isExtractorPrepared) {
            return true;
        }
        if (this.isExtractorFailed || this.isLiveStream || (str = this.currentMediaUrl) == null) {
            return false;
        }
        try {
            final Context context = this.context;
            DefaultRenderersFactory enableDecoderFallback = new NextRenderersFactory(context) { // from class: com.gunes.tv.SeekThumbnailProvider$ensureLocalExtractorInitialized$renderersFactory$1
                @Override // io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory, androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildAudioRenderers(Context context2, int extensionRendererMode, MediaCodecSelector mediaCodecSelector, boolean enableDecoderFallback2, AudioSink audioSink, Handler eventHandler, AudioRendererEventListener eventListener, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(mediaCodecSelector, "mediaCodecSelector");
                    Intrinsics.checkNotNullParameter(audioSink, "audioSink");
                    Intrinsics.checkNotNullParameter(eventHandler, "eventHandler");
                    Intrinsics.checkNotNullParameter(eventListener, "eventListener");
                    Intrinsics.checkNotNullParameter(out, "out");
                }

                @Override // androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildCameraMotionRenderers(Context context2, int extensionRendererMode, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(out, "out");
                }

                @Override // androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildMetadataRenderers(Context context2, MetadataOutput output, Looper outputLooper, int extensionRendererMode, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(output, "output");
                    Intrinsics.checkNotNullParameter(outputLooper, "outputLooper");
                    Intrinsics.checkNotNullParameter(out, "out");
                }

                @Override // io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory, androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildTextRenderers(Context context2, TextOutput output, Looper outputLooper, int extensionRendererMode, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(output, "output");
                    Intrinsics.checkNotNullParameter(outputLooper, "outputLooper");
                    Intrinsics.checkNotNullParameter(out, "out");
                }
            }.setExtensionRendererMode(2).setMediaCodecSelector(MediaCodecSelector.PREFER_SOFTWARE).setEnableDecoderFallback(true);
            Intrinsics.checkNotNullExpressionValue(enableDecoderFallback, "setEnableDecoderFallback(...)");
            DefaultTrackSelector defaultTrackSelector = new DefaultTrackSelector(this.context);
            defaultTrackSelector.setParameters(defaultTrackSelector.buildUponParameters().setForceLowestBitrate(true).setTrackTypeDisabled(1, true).setTrackTypeDisabled(3, true).setTrackTypeDisabled(5, true).build());
            DefaultLoadControl defaultLoadControlBuild = new DefaultLoadControl.Builder().setBufferDurationsMs(150, 600, 0, 0).setTargetBufferBytes(524288).setPrioritizeTimeOverSizeThresholds(false).build();
            Intrinsics.checkNotNullExpressionValue(defaultLoadControlBuild, "build(...)");
            final ExoPlayer exoPlayerBuild = new ExoPlayer.Builder(this.context).setRenderersFactory(enableDecoderFallback).setTrackSelector(defaultTrackSelector).setLoadControl(defaultLoadControlBuild).setSeekParameters(SeekParameters.PREVIOUS_SYNC).build();
            Intrinsics.checkNotNullExpressionValue(exoPlayerBuild, "build(...)");
            exoPlayerBuild.setVolume(0.0f);
            exoPlayerBuild.setPlayWhenReady(false);
            exoPlayerBuild.setVideoChangeFrameRateStrategy(Integer.MIN_VALUE);
            TextureView textureView = this.previewTextureView;
            if (textureView != null) {
                exoPlayerBuild.setVideoTextureView(textureView);
            }
            exoPlayerBuild.setVideoFrameMetadataListener(new VideoFrameMetadataListener() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda7
                @Override // androidx.media3.exoplayer.video.VideoFrameMetadataListener
                public final void onVideoFrameAboutToBeRendered(long j, long j2, Format format, MediaFormat mediaFormat) {
                    SeekThumbnailProvider.ensureLocalExtractorInitialized$lambda$2(this.f$0, j, j2, format, mediaFormat);
                }
            });
            exoPlayerBuild.addListener(new Player.Listener() { // from class: com.gunes.tv.SeekThumbnailProvider.ensureLocalExtractorInitialized.3
                @Override // androidx.media3.common.Player.Listener
                public void onTimelineChanged(Timeline timeline, int reason) {
                    Intrinsics.checkNotNullParameter(timeline, "timeline");
                    if (timeline.isEmpty() || SeekThumbnailProvider.this.isExtractorTimelineReady) {
                        return;
                    }
                    SeekThumbnailProvider.this.isExtractorTimelineReady = true;
                    Long l = SeekThumbnailProvider.this.activeSeekBucketMs;
                    if (l != null) {
                        long jQuantizeExtractorBucketMs = SeekThumbnailProvider.this.quantizeExtractorBucketMs(l.longValue());
                        SeekThumbnailProvider.this.activeSeekBucketMs = Long.valueOf(jQuantizeExtractorBucketMs);
                        SeekThumbnailProvider seekThumbnailProvider = SeekThumbnailProvider.this;
                        seekThumbnailProvider.scheduleExtractorTimeout(seekThumbnailProvider.isActiveSeekPrefetch);
                        ExoPlayer exoPlayer = exoPlayerBuild;
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            AnonymousClass3 anonymousClass3 = this;
                            exoPlayer.seekTo(jQuantizeExtractorBucketMs);
                            Result.m11376constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                    }
                }

                @Override // androidx.media3.common.Player.Listener
                public void onRenderedFirstFrame() {
                    Function0<Unit> onLiveTextureFrameRendered;
                    if (SeekThumbnailProvider.this.activeSeekBucketMs != null) {
                        SeekThumbnailProvider.this.hasCurrentSeekDispatchedFrame = true;
                        if (!SeekThumbnailProvider.this.isActiveSeekPrefetch && (onLiveTextureFrameRendered = SeekThumbnailProvider.this.getOnLiveTextureFrameRendered()) != null) {
                            onLiveTextureFrameRendered.invoke();
                        }
                        SeekThumbnailProvider.this.mainHandler.postDelayed(SeekThumbnailProvider.this.captureFrameRunnable, 16L);
                    }
                }

                @Override // androidx.media3.common.Player.Listener
                public void onPlaybackStateChanged(int playbackState) {
                    if (playbackState == 3) {
                        if (!SeekThumbnailProvider.this.isExtractorTimelineReady) {
                            SeekThumbnailProvider.this.isExtractorTimelineReady = true;
                            Long l = SeekThumbnailProvider.this.activeSeekBucketMs;
                            if (l != null) {
                                long jQuantizeExtractorBucketMs = SeekThumbnailProvider.this.quantizeExtractorBucketMs(l.longValue());
                                SeekThumbnailProvider.this.activeSeekBucketMs = Long.valueOf(jQuantizeExtractorBucketMs);
                                SeekThumbnailProvider seekThumbnailProvider = SeekThumbnailProvider.this;
                                seekThumbnailProvider.scheduleExtractorTimeout(seekThumbnailProvider.isActiveSeekPrefetch);
                                ExoPlayer exoPlayer = exoPlayerBuild;
                                try {
                                    Result.Companion companion = Result.INSTANCE;
                                    AnonymousClass3 anonymousClass3 = this;
                                    exoPlayer.seekTo(jQuantizeExtractorBucketMs);
                                    Result.m11376constructorimpl(Unit.INSTANCE);
                                    return;
                                } catch (Throwable th) {
                                    Result.Companion companion2 = Result.INSTANCE;
                                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                                    return;
                                }
                            }
                            return;
                        }
                        if (SeekThumbnailProvider.this.activeSeekBucketMs == null || !SeekThumbnailProvider.this.hasCurrentSeekDispatchedFrame) {
                            return;
                        }
                        SeekThumbnailProvider.this.mainHandler.postDelayed(SeekThumbnailProvider.this.captureFrameRunnable, 16L);
                    }
                }

                @Override // androidx.media3.common.Player.Listener
                public void onPlayerError(PlaybackException error) {
                    Intrinsics.checkNotNullParameter(error, "error");
                    Log.w(SeekThumbnailProvider.TAG, "⚠️ Yerel önizleme oynatıcısı hatası: " + error.getErrorCodeName() + " (" + error.getMessage() + ")");
                    SeekThumbnailProvider.this.mainHandler.removeCallbacks(SeekThumbnailProvider.this.extractorSeekTimeoutRunnable);
                    SeekThumbnailProvider.this.activeSeekBucketMs = null;
                    SeekThumbnailProvider.this.isActiveSeekPrefetch = false;
                    SeekThumbnailProvider.this.queuedSeekBucketMs = null;
                    SeekThumbnailProvider.this.prefetchQueueBuckets.clear();
                    SharedPlaybackSegmentCache.INSTANCE.setPreviewSeekActive(false);
                    SeekThumbnailProvider.this.isExtractorFailed = true;
                    SeekThumbnailProvider.this.releaseExtractorOnly();
                }
            });
            exoPlayerBuild.setMediaSource(buildExtractorMediaSource(str, this.currentMediaFormat, this.requestHeaders));
            exoPlayerBuild.prepare();
            this.previewPlayer = exoPlayerBuild;
            this.isExtractorPrepared = true;
            this.isExtractorTimelineReady = false;
            Log.i(TAG, "⚡ Ultra-Hızlı Yerel Keyframe Extractor v5.0 hazırlandı (FFmpeg/SW + SharedVariant + 0ms Buffer)");
            return true;
        } catch (Exception e) {
            Log.w(TAG, "Yerel Keyframe Extractor başlatılamadı: " + e.getMessage());
            this.isExtractorFailed = true;
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ensureLocalExtractorInitialized$lambda$2(SeekThumbnailProvider seekThumbnailProvider, long j, long j2, Format format, MediaFormat mediaFormat) {
        Intrinsics.checkNotNullParameter(format, "<unused var>");
        Long l = seekThumbnailProvider.activeSeekBucketMs;
        if (l == null || Math.abs((j / 1000) - l.longValue()) > 30000) {
            return;
        }
        seekThumbnailProvider.hasCurrentSeekDispatchedFrame = true;
        seekThumbnailProvider.mainHandler.postDelayed(seekThumbnailProvider.captureFrameRunnable, 16L);
    }

    private final MediaSource buildExtractorMediaSource(String url, MediaSourceType format, Map<String, String> headers) {
        ConfiguredDataSourceFactory configuredDataSourceFactory;
        boolean zIsLocalFileMedia = isLocalFileMedia(url);
        if (zIsLocalFileMedia && StringsKt.endsWith(url, "/master.m3u8", true)) {
            String path = Uri.parse(url).getPath();
            File file = path != null ? new File(new File(path).getParentFile(), "video.m3u8") : null;
            if (file != null && file.exists() && file.length() > 0) {
                url = Uri.fromFile(file).toString();
            }
        }
        Intrinsics.checkNotNull(url);
        if (zIsLocalFileMedia) {
            configuredDataSourceFactory = new DefaultDataSource.Factory(this.context);
        } else {
            configuredDataSourceFactory = new ConfiguredDataSourceFactory(this.context, headers, null, true);
        }
        MediaItem.Builder uri = new MediaItem.Builder().setUri(url);
        Intrinsics.checkNotNullExpressionValue(uri, "setUri(...)");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".ts", false, 2, (Object) null)) {
            uri.setMimeType(MimeTypes.VIDEO_MP2T);
        }
        MediaItem mediaItemBuild = uri.build();
        Intrinsics.checkNotNullExpressionValue(mediaItemBuild, "build(...)");
        DefaultLoadErrorHandlingPolicy defaultLoadErrorHandlingPolicy = new DefaultLoadErrorHandlingPolicy(2);
        DefaultExtractorsFactory constantBitrateSeekingEnabled = new DefaultExtractorsFactory().setTsExtractorFlags(9).setConstantBitrateSeekingEnabled(true);
        Intrinsics.checkNotNullExpressionValue(constantBitrateSeekingEnabled, "setConstantBitrateSeekingEnabled(...)");
        if (StringsKt.endsWith(url, ".m3u8", true)) {
            format = MediaSourceType.HLS;
        }
        int i = WhenMappings.$EnumSwitchMapping$0[format.ordinal()];
        if (i == 1) {
            HlsMediaSource hlsMediaSourceCreateMediaSource = new HlsMediaSource.Factory(configuredDataSourceFactory).setExtractorFactory(new androidx.media3.exoplayer.hls.DefaultHlsExtractorFactory(9, true)).setPlaylistParserFactory(new SanitizedHlsPlaylistParserFactory(null, true, true, 1, null)).setAllowChunklessPreparation(true).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
            Intrinsics.checkNotNull(hlsMediaSourceCreateMediaSource);
            return hlsMediaSourceCreateMediaSource;
        }
        if (i == 2) {
            DashMediaSource dashMediaSourceCreateMediaSource = new DashMediaSource.Factory(configuredDataSourceFactory).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
            Intrinsics.checkNotNull(dashMediaSourceCreateMediaSource);
            return dashMediaSourceCreateMediaSource;
        }
        ProgressiveMediaSource progressiveMediaSourceCreateMediaSource = new ProgressiveMediaSource.Factory(configuredDataSourceFactory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
        Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource);
        return progressiveMediaSourceCreateMediaSource;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void scheduleExtractorTimeout(boolean isPrefetch) {
        this.mainHandler.removeCallbacks(this.extractorSeekTimeoutRunnable);
        this.mainHandler.postDelayed(this.extractorSeekTimeoutRunnable, isPrefetch ? EXTRACTOR_PREFETCH_TIMEOUT_MS : EXTRACTOR_USER_SEEK_TIMEOUT_MS);
    }

    private final void performExtractorSeek(long bucketMs, boolean isPrefetch) {
        Object objM11376constructorimpl;
        ExoPlayer exoPlayer = this.previewPlayer;
        if (exoPlayer == null) {
            return;
        }
        long jQuantizeExtractorBucketMs = quantizeExtractorBucketMs(bucketMs);
        this.activeSeekBucketMs = Long.valueOf(jQuantizeExtractorBucketMs);
        this.isActiveSeekPrefetch = isPrefetch;
        this.hasCurrentSeekDispatchedFrame = false;
        SharedPlaybackSegmentCache.INSTANCE.setPreviewSeekActive(true);
        this.mainHandler.removeCallbacks(this.captureFrameRunnable);
        this.mainHandler.removeCallbacks(this.extractorSeekTimeoutRunnable);
        if (this.isExtractorTimelineReady) {
            scheduleExtractorTimeout(isPrefetch);
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            SeekThumbnailProvider seekThumbnailProvider = this;
            exoPlayer.seekTo(jQuantizeExtractorBucketMs);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
            this.activeSeekBucketMs = null;
            this.isActiveSeekPrefetch = false;
            this.hasCurrentSeekDispatchedFrame = false;
            SharedPlaybackSegmentCache.INSTANCE.setPreviewSeekActive(false);
            this.mainHandler.removeCallbacks(this.extractorSeekTimeoutRunnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void captureCurrentExtractorFrame() {
        Function0<Unit> function0;
        Object objM11376constructorimpl;
        Function1<? super Bitmap, Unit> function1;
        Long l = this.activeSeekBucketMs;
        if (l != null) {
            long jLongValue = l.longValue();
            if (this.hasCurrentSeekDispatchedFrame) {
                boolean z = this.isActiveSeekPrefetch;
                TextureView textureView = this.previewTextureView;
                if (textureView != null && textureView.isAvailable()) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        SeekThumbnailProvider seekThumbnailProvider = this;
                        objM11376constructorimpl = Result.m11376constructorimpl(textureView.getBitmap(256, EXTRACTOR_BITMAP_HEIGHT));
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        objM11376constructorimpl = null;
                    }
                    Bitmap bitmap = (Bitmap) objM11376constructorimpl;
                    if (bitmap != null && isBitmapNonEmpty(bitmap)) {
                        this.mainHandler.removeCallbacks(this.extractorSeekTimeoutRunnable);
                        this.mainHandler.removeCallbacks(this.captureFrameRunnable);
                        this.frameCache.put("local_" + jLongValue, bitmap);
                        long j = (jLongValue / 5000) * 5000;
                        if (j != jLongValue) {
                            this.frameCache.put("local_" + j, bitmap);
                        }
                        this.activeSeekBucketMs = null;
                        this.isActiveSeekPrefetch = false;
                        this.hasCurrentSeekDispatchedFrame = false;
                        SharedPlaybackSegmentCache.INSTANCE.setPreviewSeekActive(false);
                        if (!z && (function1 = this.latestExtractorCallback) != null) {
                            function1.invoke(bitmap);
                        }
                        processNextQueuedExtractorSeek();
                        return;
                    }
                }
                if (z || (function0 = this.onLiveTextureFrameRendered) == null) {
                    return;
                }
                function0.invoke();
            }
        }
    }

    private final void processNextQueuedExtractorSeek() {
        Long l = this.queuedSeekBucketMs;
        if (l != null) {
            this.queuedSeekBucketMs = null;
            Bitmap bitmap = this.frameCache.get("local_" + l);
            if (bitmap != null && !bitmap.isRecycled()) {
                Function1<? super Bitmap, Unit> function1 = this.latestExtractorCallback;
                if (function1 != null) {
                    function1.invoke(bitmap);
                }
            } else {
                performExtractorSeek(l.longValue(), false);
                return;
            }
        }
        while (!this.prefetchQueueBuckets.isEmpty()) {
            long jLongValue = this.prefetchQueueBuckets.removeFirst().longValue();
            Bitmap bitmap2 = this.frameCache.get("local_" + jLongValue);
            if (bitmap2 == null || bitmap2.isRecycled()) {
                performExtractorSeek(jLongValue, true);
                return;
            }
        }
    }

    private final boolean isBitmapNonEmpty(Bitmap bmp) {
        if (bmp.getWidth() > 0 && bmp.getHeight() > 0) {
            Pair[] pairArr = {TuplesKt.to(Integer.valueOf(bmp.getWidth() / 2), Integer.valueOf(bmp.getHeight() / 2)), TuplesKt.to(Integer.valueOf(bmp.getWidth() / 3), Integer.valueOf(bmp.getHeight() / 3)), TuplesKt.to(Integer.valueOf((bmp.getWidth() * 2) / 3), Integer.valueOf((bmp.getHeight() * 2) / 3)), TuplesKt.to(Integer.valueOf(bmp.getWidth() / 4), Integer.valueOf((bmp.getHeight() * 3) / 4))};
            for (int i = 0; i < 4; i++) {
                Pair pair = pairArr[i];
                int pixel = bmp.getPixel(RangesKt.coerceIn(((Number) pair.component1()).intValue(), 0, bmp.getWidth() - 1), RangesKt.coerceIn(((Number) pair.component2()).intValue(), 0, bmp.getHeight() - 1));
                int i2 = (pixel >>> 24) & 255;
                int i3 = (pixel >>> 16) & 255;
                int i4 = (pixel >>> 8) & 255;
                int i5 = pixel & 255;
                if (i2 > 0 && (i3 > 6 || i4 > 6 || i5 > 6)) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void releaseExtractorOnly() {
        Object objM11376constructorimpl;
        this.mainHandler.removeCallbacks(this.preWarmRunnable);
        this.mainHandler.removeCallbacks(this.captureFrameRunnable);
        this.mainHandler.removeCallbacks(this.extractorSeekTimeoutRunnable);
        this.mainHandler.removeCallbacks(this.idleReleaseExtractorRunnable);
        this.activeSeekBucketMs = null;
        this.isActiveSeekPrefetch = false;
        this.queuedSeekBucketMs = null;
        this.prefetchQueueBuckets.clear();
        SharedPlaybackSegmentCache.INSTANCE.setPreviewSeekActive(false);
        this.latestExtractorCallback = null;
        this.isExtractorPrepared = false;
        this.isExtractorTimelineReady = false;
        ExoPlayer exoPlayer = this.previewPlayer;
        if (exoPlayer != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                SeekThumbnailProvider seekThumbnailProvider = this;
                exoPlayer.clearVideoTextureView(this.previewTextureView);
                exoPlayer.release();
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Result.m11375boximpl(objM11376constructorimpl);
        }
        this.previewPlayer = null;
    }

    public final void release() {
        this.mainHandler.removeCallbacks(this.backgroundSpiderRunnable);
        this.mainHandler.removeCallbacks(this.idleReleaseExtractorRunnable);
        SharedPlaybackSegmentCache.INSTANCE.setUserSeeking(false);
        SharedPlaybackSegmentCache.INSTANCE.clearVodHlsSegmentStartTimes();
        releaseExtractorOnly();
        releaseLocalRetriever();
        this.mainPlayerView = null;
        this.mainPlayerPositionSupplier = null;
        TextureView textureView = this.previewTextureView;
        if (textureView != null) {
            textureView.setSurfaceTextureListener(null);
        }
        this.previewTextureView = null;
        this.frameCache.evictAll();
        this.spriteSheetCache.evictAll();
        this.thumbnailCues = CollectionsKt.emptyList();
        this.isVttLoaded = false;
        this.isVttLoading = false;
        this.activeDownloads.clear();
        this.thumbnailBaseUrl = null;
        this.thumbnailUrlPattern = null;
        this.currentMediaUrl = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:27:0x00e0  */
    public final List<ThumbnailCue> parseWebVTT(String content) {
        ArrayList arrayList = new ArrayList();
        List<String> listLines = StringsKt.lines(content);
        int i = 0;
        while (i < listLines.size()) {
            String string = StringsKt.trim((CharSequence) listLines.get(i)).toString();
            if (StringsKt.contains$default((CharSequence) string, (CharSequence) "-->", false, 2, (Object) null)) {
                List listSplit$default = StringsKt.split$default((CharSequence) string, new String[]{"-->"}, false, 0, 6, (Object) null);
                if (listSplit$default.size() == 2) {
                    long vttTimestamp = parseVttTimestamp(StringsKt.trim((CharSequence) listSplit$default.get(0)).toString());
                    long vttTimestamp2 = parseVttTimestamp(StringsKt.substringBefore$default(StringsKt.trim((CharSequence) listSplit$default.get(1)).toString(), " ", (String) null, 2, (Object) null));
                    int i2 = i + 1;
                    while (i2 < listLines.size() && StringsKt.trim((CharSequence) listLines.get(i2)).toString().length() == 0) {
                        i2++;
                    }
                    if (i2 < listLines.size()) {
                        String string2 = StringsKt.trim((CharSequence) listLines.get(i2)).toString();
                        if (string2.length() <= 0 || StringsKt.startsWith$default(string2, "WEBVTT", false, 2, (Object) null) || StringsKt.startsWith$default(string2, "NOTE", false, 2, (Object) null)) {
                            i++;
                        } else {
                            ThumbnailCue imageUrl = parseImageUrl(string2, vttTimestamp, vttTimestamp2);
                            if (imageUrl != null) {
                                arrayList.add(imageUrl);
                            }
                            i = i2 + 1;
                        }
                    } else {
                        i++;
                    }
                } else {
                    i++;
                }
            } else {
                i++;
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<ThumbnailCue> parseHlsImagePlaylist(String content, String playlistUrl) {
        int i;
        int i2;
        String str = null;
        int i3 = 2;
        String str2 = StringsKt.substringBeforeLast$default(playlistUrl, "/", (String) null, 2, (Object) null) + "/";
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = StringsKt.lines(content).iterator();
        long jCoerceAtLeast = 5000;
        int i4 = 0;
        int iIntValue = 0;
        int iCoerceAtLeast = 1;
        int iCoerceAtLeast2 = 1;
        long jDoubleValue = 0;
        long j = 0;
        while (it.hasNext()) {
            String string = StringsKt.trim((CharSequence) it.next()).toString();
            String str3 = string;
            if (str3.length() != 0) {
                if (StringsKt.startsWith$default(string, "#EXT-X-TILES:", false, i3, (Object) str)) {
                    MatchResult matchResultFind$default = Regex.find$default(new Regex("RESOLUTION=(\\d+)x(\\d+)"), str3, 0, i3, str);
                    if (matchResultFind$default != null) {
                        Integer intOrNull = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(1));
                        int iIntValue2 = intOrNull != null ? intOrNull.intValue() : 0;
                        Integer intOrNull2 = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(i3));
                        iIntValue = intOrNull2 != null ? intOrNull2.intValue() : 0;
                        i4 = iIntValue2;
                    }
                    MatchResult matchResultFind$default2 = Regex.find$default(new Regex("LAYOUT=(\\d+)x(\\d+)"), str3, 0, i3, str);
                    if (matchResultFind$default2 != null) {
                        Integer intOrNull3 = StringsKt.toIntOrNull(matchResultFind$default2.getGroupValues().get(1));
                        iCoerceAtLeast = RangesKt.coerceAtLeast(intOrNull3 != null ? intOrNull3.intValue() : 1, 1);
                        Integer intOrNull4 = StringsKt.toIntOrNull(matchResultFind$default2.getGroupValues().get(i3));
                        iCoerceAtLeast2 = RangesKt.coerceAtLeast(intOrNull4 != null ? intOrNull4.intValue() : 1, 1);
                    }
                    MatchResult matchResultFind$default3 = Regex.find$default(new Regex("DURATION=([0-9.]+)"), str3, 0, i3, str);
                    if (matchResultFind$default3 != null) {
                        Double doubleOrNull = StringsKt.toDoubleOrNull(matchResultFind$default3.getGroupValues().get(1));
                        jCoerceAtLeast = RangesKt.coerceAtLeast((long) ((doubleOrNull != null ? doubleOrNull.doubleValue() : 5.0d) * 1000.0d), 500L);
                    }
                } else if (StringsKt.startsWith$default(string, "#EXTINF:", false, i3, (Object) str)) {
                    Double doubleOrNull2 = StringsKt.toDoubleOrNull(StringsKt.trim((CharSequence) StringsKt.substringBefore$default(StringsKt.removePrefix(string, (CharSequence) "#EXTINF:"), ",", str, i3, str)).toString());
                    jDoubleValue = (long) ((doubleOrNull2 != null ? doubleOrNull2.doubleValue() : FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) * 1000.0d);
                } else {
                    if (!StringsKt.startsWith$default(string, "#", false, i3, (Object) str)) {
                        String strResolveUrlWithBase = resolveUrlWithBase(string, str2);
                        if (i4 <= 0 || iIntValue <= 0 || (iCoerceAtLeast <= 1 && iCoerceAtLeast2 <= 1)) {
                            i2 = iCoerceAtLeast;
                            i = iCoerceAtLeast2;
                            if (jDoubleValue <= 0) {
                                jDoubleValue = jCoerceAtLeast;
                            }
                            long j2 = j + jDoubleValue;
                            arrayList.add(new ThumbnailCue(j, j2, strResolveUrlWithBase, 0, 0, 0, 0, false, 120, null));
                            j = j2;
                        } else {
                            int i5 = iCoerceAtLeast * iCoerceAtLeast2;
                            long j3 = jDoubleValue > 0 ? j + jDoubleValue : Long.MAX_VALUE;
                            int i6 = 0;
                            while (i6 < i5 && j < j3) {
                                long jCoerceAtMost = RangesKt.coerceAtMost(j + jCoerceAtLeast, j3);
                                arrayList.add(new ThumbnailCue(j, jCoerceAtMost, strResolveUrlWithBase, (i6 % iCoerceAtLeast) * i4, (i6 / iCoerceAtLeast) * iIntValue, i4, iIntValue, true));
                                j = jCoerceAtMost;
                                j3 = j3;
                                iCoerceAtLeast2 = iCoerceAtLeast2;
                                i6++;
                                iCoerceAtLeast = iCoerceAtLeast;
                            }
                            i2 = iCoerceAtLeast;
                            i = iCoerceAtLeast2;
                            j = j;
                        }
                        jDoubleValue = 0;
                    }
                    iCoerceAtLeast = i2;
                    iCoerceAtLeast2 = i;
                    str = null;
                    i3 = 2;
                }
            }
            i2 = iCoerceAtLeast;
            i = iCoerceAtLeast2;
            iCoerceAtLeast = i2;
            iCoerceAtLeast2 = i;
            str = null;
            i3 = 2;
        }
        return arrayList;
    }

    private final ThumbnailCue parseImageUrl(String urlLine, long startMs, long endMs) {
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) urlLine, "#xywh=", 0, false, 6, (Object) null);
        if (iIndexOf$default > 0) {
            String strSubstring = urlLine.substring(0, iIndexOf$default);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            String strResolveUrl = resolveUrl(strSubstring);
            String strSubstring2 = urlLine.substring(iIndexOf$default + 6);
            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
            List listSplit$default = StringsKt.split$default((CharSequence) strSubstring2, new String[]{","}, false, 0, 6, (Object) null);
            if (listSplit$default.size() == 4) {
                Integer intOrNull = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) listSplit$default.get(0)).toString());
                int iIntValue = intOrNull != null ? intOrNull.intValue() : 0;
                Integer intOrNull2 = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) listSplit$default.get(1)).toString());
                int iIntValue2 = intOrNull2 != null ? intOrNull2.intValue() : 0;
                Integer intOrNull3 = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) listSplit$default.get(2)).toString());
                int iIntValue3 = intOrNull3 != null ? intOrNull3.intValue() : 0;
                Integer intOrNull4 = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) listSplit$default.get(3)).toString());
                return new ThumbnailCue(startMs, endMs, strResolveUrl, iIntValue, iIntValue2, iIntValue3, intOrNull4 != null ? intOrNull4.intValue() : 0, true);
            }
        }
        String strResolveUrl2 = resolveUrl(urlLine);
        if (strResolveUrl2.length() > 0) {
            return new ThumbnailCue(startMs, endMs, strResolveUrl2, 0, 0, 0, 0, false, 248, null);
        }
        return null;
    }

    private final String resolveUrl(String url) {
        return resolveUrlWithBase(url, this.vttBaseUrl);
    }

    private final String resolveUrlWithBase(String url, String baseUrlStr) {
        if (StringsKt.startsWith$default(url, "http://", false, 2, (Object) null) || StringsKt.startsWith$default(url, "https://", false, 2, (Object) null) || StringsKt.startsWith$default(url, "file://", false, 2, (Object) null) || StringsKt.startsWith$default(url, "content://", false, 2, (Object) null)) {
            return url;
        }
        if (StringsKt.startsWith$default(url, "//", false, 2, (Object) null)) {
            return "https:" + url;
        }
        if (StringsKt.startsWith$default(url, "/", false, 2, (Object) null)) {
            try {
                URL url2 = new URL(baseUrlStr);
                return url2.getProtocol() + "://" + url2.getHost() + url;
            } catch (Exception unused) {
                return baseUrlStr + url;
            }
        }
        return baseUrlStr + url;
    }

    /* JADX WARN: Not initialized variable reg: 15, insn: 0x00d6: RETURN (r15 I:long) A[SYNTHETIC], block:B:28:? */
    private final long parseVttTimestamp(String timestamp) {
        long j;
        try {
            List listSplit$default = StringsKt.split$default((CharSequence) timestamp, new String[]{":"}, false, 0, 6, (Object) null);
            int size = listSplit$default.size();
            try {
                if (size != 2) {
                    if (size != 3) {
                        return 0L;
                    }
                    List listSplit$default2 = StringsKt.split$default((CharSequence) listSplit$default.get(2), new String[]{".", ","}, false, 0, 6, (Object) null);
                    return (Long.parseLong((String) listSplit$default.get(0)) * ((long) 3600000)) + (Long.parseLong((String) listSplit$default.get(1)) * ((long) 60000)) + (Long.parseLong((String) listSplit$default2.get(0)) * ((long) 1000)) + (listSplit$default2.size() > 1 ? Long.parseLong(StringsKt.take(StringsKt.padEnd((String) listSplit$default2.get(1), 3, '0'), 3)) : 0L);
                }
                long j2 = 0;
                List listSplit$default3 = StringsKt.split$default((CharSequence) listSplit$default.get(1), new String[]{".", ","}, false, 0, 6, (Object) null);
                long j3 = (Long.parseLong((String) listSplit$default.get(0)) * ((long) 60000)) + (Long.parseLong((String) listSplit$default3.get(0)) * ((long) 1000));
                if (listSplit$default3.size() > 1) {
                    j2 = Long.parseLong(StringsKt.take(StringsKt.padEnd((String) listSplit$default3.get(1), 3, '0'), 3));
                }
                return j3 + j2;
            } catch (Exception unused) {
                return j;
            }
        } catch (Exception unused2) {
            return 0L;
        }
    }

    private final ThumbnailCue findCueForPosition(long positionMs) {
        Object next = null;
        if (this.thumbnailCues.isEmpty()) {
            return null;
        }
        int size = this.thumbnailCues.size() - 1;
        int i = 0;
        while (i <= size) {
            int i2 = (i + size) / 2;
            ThumbnailCue thumbnailCue = this.thumbnailCues.get(i2);
            if (positionMs < thumbnailCue.getStartMs()) {
                size = i2 - 1;
            } else {
                if (positionMs < thumbnailCue.getEndMs()) {
                    return thumbnailCue;
                }
                i = i2 + 1;
            }
        }
        Iterator<T> it = this.thumbnailCues.iterator();
        if (it.hasNext()) {
            next = it.next();
            if (it.hasNext()) {
                long jAbs = Math.abs(((ThumbnailCue) next).getStartMs() - positionMs);
                do {
                    Object next2 = it.next();
                    long jAbs2 = Math.abs(((ThumbnailCue) next2).getStartMs() - positionMs);
                    if (jAbs > jAbs2) {
                        next = next2;
                        jAbs = jAbs2;
                    }
                } while (it.hasNext());
            }
        }
        return (ThumbnailCue) next;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String findThumbnailTrackUrl(String playlistContent, String masterUrl) {
        MatchResult matchResultFind$default;
        String str = StringsKt.substringBeforeLast$default(masterUrl, "/", (String) null, 2, (Object) null) + "/";
        List<String> listLines = StringsKt.lines(playlistContent);
        int size = listLines.size();
        for (int i = 0; i < size; i++) {
            String string = StringsKt.trim((CharSequence) listLines.get(i)).toString();
            if (StringsKt.startsWith$default(string, "#EXT-X-IMAGE-STREAM-INF", false, 2, (Object) null)) {
                MatchResult matchResultFind$default2 = Regex.find$default(new Regex("URI=\"([^\"]+)\""), string, 0, 2, null);
                if (matchResultFind$default2 != null) {
                    return resolveUrlWithBase(matchResultFind$default2.getGroupValues().get(1), str);
                }
                int i2 = i + 1;
                if (i2 < listLines.size()) {
                    String string2 = StringsKt.trim((CharSequence) listLines.get(i2)).toString();
                    if (string2.length() > 0 && !StringsKt.startsWith$default(string2, "#", false, 2, (Object) null)) {
                        return resolveUrlWithBase(string2, str);
                    }
                }
            }
            String str2 = string;
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "URI=", false, 2, (Object) null) && ((StringsKt.contains((CharSequence) str2, (CharSequence) "THUMBNAILS", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "SPRITE", true)) && (matchResultFind$default = Regex.find$default(new Regex("URI=\"([^\"]+)\""), str2, 0, 2, null)) != null)) {
                return resolveUrlWithBase(matchResultFind$default.getGroupValues().get(1), str);
            }
        }
        return null;
    }

    static /* synthetic */ Bitmap downloadBitmap$default(SeekThumbnailProvider seekThumbnailProvider, String str, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 2;
        }
        return seekThumbnailProvider.downloadBitmap(str, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Bitmap downloadBitmap(String url, int sampleSize) {
        if (this.dataSourceFactory != null) {
            return downloadBitmapViaCronet(url, sampleSize);
        }
        return downloadBitmapViaHttp(url, sampleSize);
    }

    private final Bitmap downloadBitmapViaCronet(String url, int sampleSize) {
        try {
            DataSource.Factory factory = this.dataSourceFactory;
            Intrinsics.checkNotNull(factory);
            DataSource dataSourceCreateDataSource = factory.createDataSource();
            Intrinsics.checkNotNullExpressionValue(dataSourceCreateDataSource, "createDataSource(...)");
            DataSpec dataSpecBuild = new DataSpec.Builder().setUri(Uri.parse(url)).setHttpRequestHeaders(this.requestHeaders).build();
            Intrinsics.checkNotNullExpressionValue(dataSpecBuild, "build(...)");
            dataSourceCreateDataSource.open(dataSpecBuild);
            byte[] bArr = new byte[8192];
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            while (true) {
                int i = dataSourceCreateDataSource.read(bArr, 0, 8192);
                if (i == -1) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, i);
            }
            dataSourceCreateDataSource.close();
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            Intrinsics.checkNotNull(byteArray);
            if (byteArray.length == 0) {
                return null;
            }
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inSampleSize = RangesKt.coerceAtLeast(sampleSize, 1);
            return BitmapFactory.decodeByteArray(byteArray, 0, byteArray.length, options);
        } catch (Exception e) {
            Log.w(TAG, "Cronet downloadBitmap hata: " + e.getClass().getSimpleName() + ": " + e.getMessage() + " → " + url);
            return downloadBitmapViaHttp(url, sampleSize);
        }
    }

    private final Bitmap downloadBitmapViaHttp(String url, int sampleSize) {
        try {
            URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setConnectTimeout(3000);
            httpURLConnection.setReadTimeout(3000);
            httpURLConnection.setInstanceFollowRedirects(true);
            applyRequestHeaders(httpURLConnection);
            if (httpURLConnection.getResponseCode() == 200) {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inSampleSize = RangesKt.coerceAtLeast(sampleSize, 1);
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(httpURLConnection.getInputStream(), null, options);
                httpURLConnection.disconnect();
                return bitmapDecodeStream;
            }
            httpURLConnection.disconnect();
            return null;
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String downloadText(String url) {
        String strDownloadTextViaDataSource;
        SharedPlaybackSegmentCache.CachedResource cachedResource = SharedPlaybackSegmentCache.INSTANCE.get(url);
        if (cachedResource != null) {
            if (!(cachedResource.getData().length == 0)) {
                return new String(cachedResource.getData(), Charsets.UTF_8);
            }
        }
        return (this.dataSourceFactory == null || (strDownloadTextViaDataSource = downloadTextViaDataSource(url)) == null) ? downloadTextViaHttp(url) : strDownloadTextViaDataSource;
    }

    private final String downloadTextViaDataSource(String url) {
        try {
            DataSource.Factory factory = this.dataSourceFactory;
            Intrinsics.checkNotNull(factory);
            DataSource dataSourceCreateDataSource = factory.createDataSource();
            Intrinsics.checkNotNullExpressionValue(dataSourceCreateDataSource, "createDataSource(...)");
            DataSpec dataSpecBuild = new DataSpec.Builder().setUri(Uri.parse(url)).setHttpRequestHeaders(this.requestHeaders).build();
            Intrinsics.checkNotNullExpressionValue(dataSpecBuild, "build(...)");
            dataSourceCreateDataSource.open(dataSpecBuild);
            byte[] bArr = new byte[4096];
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            while (true) {
                int i = dataSourceCreateDataSource.read(bArr, 0, 4096);
                if (i == -1) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, i);
            }
            dataSourceCreateDataSource.close();
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            Intrinsics.checkNotNull(byteArray);
            if (!(byteArray.length == 0)) {
                SharedPlaybackSegmentCache.putManifestOrResource$default(SharedPlaybackSegmentCache.INSTANCE, url, byteArray, null, 4, null);
                return new String(byteArray, Charsets.UTF_8);
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private final String downloadTextViaHttp(String url) {
        try {
            URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setConnectTimeout(5000);
            httpURLConnection.setReadTimeout(5000);
            httpURLConnection.setInstanceFollowRedirects(true);
            applyRequestHeaders(httpURLConnection);
            if (httpURLConnection.getResponseCode() == 200) {
                String text = TextStreamsKt.readText(new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream())));
                httpURLConnection.disconnect();
                if (text.length() > 0) {
                    SharedPlaybackSegmentCache sharedPlaybackSegmentCache = SharedPlaybackSegmentCache.INSTANCE;
                    byte[] bytes = text.getBytes(Charsets.UTF_8);
                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                    SharedPlaybackSegmentCache.putManifestOrResource$default(sharedPlaybackSegmentCache, url, bytes, null, 4, null);
                }
                return text;
            }
            httpURLConnection.disconnect();
            return null;
        } catch (Exception unused) {
        }
    }

    private final void applyRequestHeaders(HttpURLConnection connection) {
        if (!this.requestHeaders.containsKey("User-Agent")) {
            connection.setRequestProperty("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0");
        }
        Map<String, String> map = this.requestHeaders;
        final AnonymousClass1 anonymousClass1 = new AnonymousClass1(connection);
        map.forEach(new BiConsumer() { // from class: com.gunes.tv.SeekThumbnailProvider$$ExternalSyntheticLambda1
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                anonymousClass1.invoke(obj, obj2);
            }
        });
    }

    /* JADX INFO: renamed from: com.gunes.tv.SeekThumbnailProvider$applyRequestHeaders$1, reason: invalid class name */
    /* JADX INFO: compiled from: SeekThumbnailProvider.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    static final /* synthetic */ class AnonymousClass1 extends FunctionReferenceImpl implements Function2<String, String, Unit> {
        AnonymousClass1(Object obj) {
            super(2, obj, HttpURLConnection.class, "setRequestProperty", "setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V", 0);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Unit invoke(String str, String str2) {
            invoke2(str, str2);
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final void invoke2(String str, String str2) {
            ((HttpURLConnection) this.receiver).setRequestProperty(str, str2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Bitmap cropSpriteSheet(Bitmap src, int x, int y, int w, int h) {
        if (w <= 0 || h <= 0) {
            return src;
        }
        try {
            int iCoerceIn = RangesKt.coerceIn(x, 0, RangesKt.coerceAtLeast(src.getWidth() - 1, 0));
            int iCoerceIn2 = RangesKt.coerceIn(y, 0, RangesKt.coerceAtLeast(src.getHeight() - 1, 0));
            int iCoerceAtMost = RangesKt.coerceAtMost(w, src.getWidth() - iCoerceIn);
            int iCoerceAtMost2 = RangesKt.coerceAtMost(h, src.getHeight() - iCoerceIn2);
            if (iCoerceAtMost > 0 && iCoerceAtMost2 > 0) {
                src = Bitmap.createBitmap(src, iCoerceIn, iCoerceIn2, iCoerceAtMost, iCoerceAtMost2);
            }
            Intrinsics.checkNotNull(src);
            return src;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x003e  */
    public final void setRequestHeaders(Map<String, String> headers) {
        Map<String, String> mapEmptyMap;
        if (headers == null) {
            mapEmptyMap = MapsKt.emptyMap();
        } else {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Map.Entry<String, String> entry : headers.entrySet()) {
                if (!StringsKt.isBlank(entry.getValue())) {
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
            }
            mapEmptyMap = MapsKt.toMap(linkedHashMap);
            if (mapEmptyMap == null) {
                mapEmptyMap = MapsKt.emptyMap();
            }
        }
        this.requestHeaders = mapEmptyMap;
    }
}
