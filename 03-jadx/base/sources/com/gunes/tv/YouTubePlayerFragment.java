package com.gunes.tv;

import android.app.PendingIntent;
import android.app.PictureInPictureParams;
import android.app.RemoteAction;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.Rational;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.animation.DecelerateInterpolator;
import android.webkit.ConsoleMessage;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebStorage;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.Lifecycle;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.dialog.MaterialAlertDialogBuilder;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.PlayerConstants;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.YouTubePlayer;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.options.IFramePlayerOptions;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.views.YouTubePlayerView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: YouTubePlayerFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0099\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b$\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\bB*\u0001`\b\u0007\u0018\u0000 õ\u00012\u00020\u0001:\bó\u0001ô\u0001õ\u0001ö\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010l\u001a\u00020m2\b\u0010n\u001a\u0004\u0018\u00010oH\u0016J&\u0010p\u001a\u0004\u0018\u00010\r2\u0006\u0010q\u001a\u00020r2\b\u0010s\u001a\u0004\u0018\u00010t2\b\u0010n\u001a\u0004\u0018\u00010oH\u0016J\u001a\u0010u\u001a\u00020m2\u0006\u0010v\u001a\u00020\r2\b\u0010n\u001a\u0004\u0018\u00010oH\u0016J\u0010\u0010w\u001a\u00020m2\u0006\u0010x\u001a\u00020yH\u0002J\u0010\u0010z\u001a\u00020m2\u0006\u0010{\u001a\u000203H\u0002JB\u0010|\u001a\u00020m2\u0006\u0010{\u001a\u0002032\n\b\u0002\u0010}\u001a\u0004\u0018\u0001032\n\b\u0002\u00105\u001a\u0004\u0018\u0001032\u0010\b\u0002\u0010~\u001a\n\u0012\u0004\u0012\u00020:\u0018\u00010D2\b\b\u0002\u0010\u007f\u001a\u000207J$\u0010\u0080\u0001\u001a\u00020m2\u0007\u0010\u0081\u0001\u001a\u0002032\u0007\u0010\u0082\u0001\u001a\u00020O2\u0007\u0010\u0083\u0001\u001a\u000207H\u0002J9\u0010\u0084\u0001\u001a\u00020m2\b\u0010{\u001a\u0004\u0018\u0001032\b\u0010}\u001a\u0004\u0018\u0001032\t\u0010\u0085\u0001\u001a\u0004\u0018\u0001032\u000f\u0010\u0086\u0001\u001a\n\u0012\u0004\u0012\u00020:\u0018\u00010DH\u0002J\t\u0010\u0087\u0001\u001a\u00020mH\u0002J\t\u0010\u0088\u0001\u001a\u00020mH\u0002J\u0012\u0010\u0089\u0001\u001a\u00020m2\u0007\u0010\u008a\u0001\u001a\u00020OH\u0002J\t\u0010\u008b\u0001\u001a\u000207H\u0002J\t\u0010\u008c\u0001\u001a\u000207H\u0002J\t\u0010\u008d\u0001\u001a\u00020mH\u0002J\t\u0010\u008e\u0001\u001a\u00020mH\u0002J\u0012\u0010\u008f\u0001\u001a\u00020m2\u0007\u0010\u0090\u0001\u001a\u00020:H\u0002J\u0014\u0010\u0091\u0001\u001a\u00020m2\t\b\u0002\u0010\u0092\u0001\u001a\u000207H\u0002J\u0012\u0010\u0093\u0001\u001a\u0002032\u0007\u0010\u0094\u0001\u001a\u00020OH\u0002J\u0012\u0010\u0095\u0001\u001a\u0002032\u0007\u0010\u0096\u0001\u001a\u000203H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020m2\u0007\u0010\u0098\u0001\u001a\u00020\rH\u0003J\t\u0010\u0099\u0001\u001a\u00020mH\u0002J\t\u0010\u009a\u0001\u001a\u000207H\u0002J\t\u0010\u009b\u0001\u001a\u00020mH\u0002J\u0013\u0010\u009c\u0001\u001a\u00020m2\b\u0010\u009d\u0001\u001a\u00030\u009e\u0001H\u0002J\u0010\u0010\u009f\u0001\u001a\u00020m2\u0007\u0010 \u0001\u001a\u000207J\u000f\u0010¡\u0001\u001a\u000207H\u0000¢\u0006\u0003\b¢\u0001J\u000f\u0010£\u0001\u001a\u00020mH\u0000¢\u0006\u0003\b¤\u0001J\u0010\u0010¥\u0001\u001a\u00030¦\u0001H\u0000¢\u0006\u0003\b§\u0001J\u0018\u0010¨\u0001\u001a\t\u0012\u0005\u0012\u00030©\u00010D2\u0006\u0010x\u001a\u00020yH\u0002J\t\u0010ª\u0001\u001a\u00020mH\u0002J\u0018\u0010«\u0001\u001a\u00020m2\u0007\u0010¬\u0001\u001a\u000207H\u0000¢\u0006\u0003\b\u00ad\u0001J\t\u0010®\u0001\u001a\u00020mH\u0002J\t\u0010¯\u0001\u001a\u00020mH\u0002J\t\u0010°\u0001\u001a\u00020mH\u0002J\u001a\u0010±\u0001\u001a\u00020m2\u0007\u0010\u0096\u0001\u001a\u0002032\u0006\u0010}\u001a\u000203H\u0002J\t\u0010²\u0001\u001a\u00020mH\u0002J\u0011\u0010³\u0001\u001a\u0002072\b\u0010´\u0001\u001a\u00030µ\u0001J\u0012\u0010¶\u0001\u001a\u0002072\u0007\u0010·\u0001\u001a\u00020<H\u0002J\u001b\u0010¸\u0001\u001a\u00020m2\u0007\u0010¹\u0001\u001a\u00020<2\u0007\u0010º\u0001\u001a\u000203H\u0002J\u0014\u0010»\u0001\u001a\u00020L2\t\u0010¼\u0001\u001a\u0004\u0018\u000103H\u0002J\u0012\u0010½\u0001\u001a\u00020m2\u0007\u0010¾\u0001\u001a\u00020LH\u0002J\u001b\u0010¿\u0001\u001a\u00020m2\u0007\u0010À\u0001\u001a\u00020J2\u0007\u0010Á\u0001\u001a\u000207H\u0002J\u001a\u0010Â\u0001\u001a\u0002032\u0006\u0010{\u001a\u0002032\u0007\u0010Ã\u0001\u001a\u00020OH\u0002J$\u0010Ä\u0001\u001a\u00020m2\u0006\u0010{\u001a\u0002032\u000b\b\u0002\u0010Å\u0001\u001a\u0004\u0018\u00010OH\u0003¢\u0006\u0003\u0010Æ\u0001J\t\u0010Ç\u0001\u001a\u00020mH\u0003J\u001a\u0010È\u0001\u001a\u00020m2\u0007\u0010É\u0001\u001a\u0002032\u0006\u0010{\u001a\u000203H\u0002J$\u0010Ê\u0001\u001a\u00020m2\u0006\u0010{\u001a\u0002032\u000b\b\u0002\u0010Å\u0001\u001a\u0004\u0018\u00010OH\u0002¢\u0006\u0003\u0010Æ\u0001J\u001a\u0010Ë\u0001\u001a\u00020m2\u0006\u0010{\u001a\u0002032\u0007\u0010Ì\u0001\u001a\u00020TH\u0002J\t\u0010Í\u0001\u001a\u00020mH\u0002J\u0012\u0010Î\u0001\u001a\u00020m2\u0007\u0010Ï\u0001\u001a\u00020tH\u0002J\u0014\u0010Ð\u0001\u001a\u0004\u0018\u0001032\u0007\u0010¼\u0001\u001a\u00020LH\u0002J\u0012\u0010Ñ\u0001\u001a\u00020m2\u0007\u0010Ò\u0001\u001a\u000203H\u0002J\t\u0010Ó\u0001\u001a\u00020mH\u0002J\u0012\u0010Ô\u0001\u001a\u00020m2\u0007\u0010Õ\u0001\u001a\u00020\tH\u0002J\t\u0010Ö\u0001\u001a\u00020mH\u0002J\u0014\u0010×\u0001\u001a\u0004\u0018\u00010L2\u0007\u0010\u0096\u0001\u001a\u000203H\u0002J\u000b\u0010Ø\u0001\u001a\u0004\u0018\u00010\tH\u0002J\t\u0010Ù\u0001\u001a\u00020mH\u0002J\u001d\u0010Ú\u0001\u001a\u00020m2\u0007\u0010Û\u0001\u001a\u0002032\t\b\u0002\u0010Ü\u0001\u001a\u000207H\u0002J\u0014\u0010Ý\u0001\u001a\u00020m2\t\b\u0002\u0010Þ\u0001\u001a\u000207H\u0002J\t\u0010ß\u0001\u001a\u00020mH\u0002J\t\u0010à\u0001\u001a\u00020mH\u0002J\t\u0010á\u0001\u001a\u00020mH\u0002J\u0012\u0010â\u0001\u001a\u00020m2\u0007\u0010ã\u0001\u001a\u00020OH\u0002J\u0012\u0010ä\u0001\u001a\u00020m2\u0007\u0010å\u0001\u001a\u00020OH\u0002J\t\u0010æ\u0001\u001a\u00020mH\u0002J\u0012\u0010ç\u0001\u001a\u00020m2\u0007\u0010è\u0001\u001a\u000203H\u0002J\t\u0010é\u0001\u001a\u00020mH\u0002J\t\u0010ê\u0001\u001a\u00020mH\u0002J\t\u0010ë\u0001\u001a\u00020mH\u0002J\t\u0010ì\u0001\u001a\u00020mH\u0002J\t\u0010í\u0001\u001a\u00020mH\u0002J\t\u0010î\u0001\u001a\u00020mH\u0002J\t\u0010ï\u0001\u001a\u00020mH\u0016J\t\u0010ð\u0001\u001a\u00020mH\u0016J\t\u0010ñ\u0001\u001a\u00020mH\u0016J\t\u0010ò\u0001\u001a\u00020mH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u000fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u000fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020+X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u00108\u001a\b\u0012\u0004\u0012\u00020:09X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010=\u001a\u0004\u0018\u00010>X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010C\u001a\b\u0012\u0004\u0012\u0002030DX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010G\u001a\u0004\u0018\u00010HX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010I\u001a\u0004\u0018\u00010JX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010K\u001a\u0004\u0018\u00010LX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020OX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020OX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010Q\u001a\u00020<X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010R\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020TX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010U\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010V\u001a\u0004\u0018\u00010WX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010X\u001a\u0004\u0018\u00010YX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010[\u001a\u0002072\u0006\u0010Z\u001a\u000207@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b[\u0010\\R\u000e\u0010]\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010^\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010_\u001a\u00020`X\u0082\u0004¢\u0006\u0004\n\u0002\u0010aR\u0014\u0010b\u001a\b\u0012\u0004\u0012\u00020c0DX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010d\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010e\u001a\u00020fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010g\u001a\u00020hX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010i\u001a\u00020WX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010j\u001a\u0004\u0018\u00010WX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010k\u001a\u0004\u0018\u00010WX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006÷\u0001"}, d2 = {"Lcom/gunes/tv/YouTubePlayerFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "rootContainer", "Landroid/widget/FrameLayout;", "youTubePlayerView", "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/views/YouTubePlayerView;", "fallbackWebView", "Landroid/webkit/WebView;", "progressLoading", "Landroid/widget/ProgressBar;", "layoutControls", "Landroid/view/View;", "layoutError", "Landroid/widget/LinearLayout;", "tvTitle", "Landroid/widget/TextView;", "tvChannel", "btnBack", "Landroid/widget/ImageButton;", "btnPip", "btnQuality", "Lcom/google/android/material/button/MaterialButton;", "btnOpenInYoutube", "btnSwitchEngine", "tvErrorMessage", "btnErrorTryWeb", "btnErrorOpenYoutube", "btnErrorReturnBrowser", "centerTransportControls", "btnPrev", "btnRewind", "btnPlayPause", "btnForward", "btnNext", "seekBar", "Landroid/widget/SeekBar;", "tvCurrentTime", "tvDuration", "tvQueueInfo", "layoutHud", "ivHudIcon", "Landroid/widget/ImageView;", "tvHudText", "layoutMiniControls", "tvMiniTitle", "btnMiniPlayPause", "btnMiniExpand", "btnMiniClose", "youtubeVideoId", "", "videoTitle", "channelName", "isTrailerMode", "", "videoQueue", "", "Lcom/gunes/tv/YouTubeQueueItem;", "currentQueueIndex", "", "youTubePlayer", "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;", "isIframeInitialized", "isDirectEmbedConfigured", "isDirectEmbedReady", "hasTriedIframeFallback", "availableQualityCodes", "", "lastLoggedDecodedDims", "isYouTubeAdPlaying", "touchGestureDetector", "Landroid/view/GestureDetector;", "playerState", "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerState;", "lastReportedQuality", "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlaybackQuality;", "isReloadingQuality", "currentPlaybackSeconds", "", "videoDurationSeconds", "lastDisplayedSecond", "isUserSeeking", "lastSavedProgressMs", "", "internalWebView", "qualityReloadRunnable", "Ljava/lang/Runnable;", "pendingInitLayoutListener", "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;", "value", "isMiniPlayerMode", "()Z", "isInPipMode", "pipControlReceiverRegistered", "pipControlReceiver", "com/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1", "Lcom/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1;", "qualityOptions", "Lcom/gunes/tv/YouTubePlayerFragment$QualityOption;", "selectedQualityCode", "currentEngine", "Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;", "mainHandler", "Landroid/os/Handler;", "hideControlsRunnable", "hideHudRunnable", "initTimeoutRunnable", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "clearStaleYouTubeWebStorageOnce", "ctx", "Landroid/content/Context;", "startPlayerWhenLaidOut", "videoId", "playVideo", TvContractCompat.ProgramColumns.COLUMN_TITLE, "queue", "isTrailer", "loadVideoWarmOrCold", "cleanId", "resumeSec", "showResumeHud", "setupQueue", TvContractCompat.PARAM_CHANNEL, "incomingQueue", "updateHeaderAndQueueUi", "resetProgressUi", "syncProgressUi", "second", "hasPreviousInQueue", "hasNextInQueue", "playPreviousInQueue", "playNextInQueue", "loadQueueItemAtCurrentIndex", "item", "saveCurrentPlaybackProgress", "force", "formatTimeSec", "totalSeconds", "getQualityTitle", "code", "setupListeners", "rootView", "closePlayer", "canUseSystemPip", "handlePipOrMiniButtonClick", "enterSystemPictureInPictureDirect", "act", "Lcom/gunes/tv/MainActivity;", "setMiniPlayerMode", "enable", "shouldEnterPictureInPicture", "shouldEnterPictureInPicture$app_release", "prepareForPictureInPicture", "prepareForPictureInPicture$app_release", "buildPictureInPictureParams", "Landroid/app/PictureInPictureParams;", "buildPictureInPictureParams$app_release", "buildPipRemoteActions", "Landroid/app/RemoteAction;", "refreshPipActionsIfInPip", "onHostPictureInPictureModeChanged", "inPip", "onHostPictureInPictureModeChanged$app_release", "registerPipControlReceiver", "unregisterPipControlReceiver", "showQualitySelectionDialog", "applyVideoQuality", "setupTvFocusIndicators", "handleRemoteKeyEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "handleControlsDpadNavigation", "keyCode", "showHudFeedback", "iconRes", "text", "parsePlaybackQuality", "quality", "updateQualityButtonLabel", "playbackQuality", "handlePlayerStateTransition", RemoteConfigConstants.ResponseFieldKey.STATE, "isDirectEmbed", "buildDirectEmbedUrl", "startSec", "startDirectEmbedPlayer", "overrideStartSec", "(Ljava/lang/String;Ljava/lang/Float;)V", "configureDirectEmbedWebView", "injectDirectEmbedBridge", "targetQuality", "startIframePlayer", "schedulePlaybackStartTimeout", "delayMs", "optimizeInternalWebView", "findAndConfigureWebView", "group", "formatLiveQualityLabel", "logWebViewViewportDiagnostics", "tag", "syncPlayerSizeAndQualityHint", "configureHardwareAcceleration", "webView", "resetNativeViewportScale", "qualityCodeToPlaybackQuality", "getActiveWebView", "applyNativeViewportQuality", "applyActivePlayerQualityRange", "qualityCode", "flushBuffer", "enforceFluidVideoQuality", "reloadStream", "togglePlayPause", "resumePlayback", "pausePlayback", "seekToAbsolute", "targetSeconds", "seekRelative", "deltaSeconds", "openExternalYouTubeApp", "showError", "message", "showControls", "hideControls", "toggleControls", "scheduleAutoHideControls", "resetControlsTimer", "cancelTimeout", "onResume", "onStop", "onDestroyView", "onDestroy", "QualityOption", "EngineMode", "Companion", "DirectEmbedBridge", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class YouTubePlayerFragment extends Fragment {
    private static final String ACTION_YT_PIP_CONTROL = "com.gunes.tv.action.YT_PIP_CONTROL";
    private static final String ARG_CHANNEL = "CHANNEL";
    private static final String ARG_IS_TRAILER = "IS_TRAILER";
    private static final String ARG_QUEUE = "QUEUE";
    private static final String ARG_TITLE = "TITLE";
    private static final String ARG_VIDEO_ID = "VIDEO_ID";
    private static final long AUTO_HIDE_CONTROLS_DELAY_MS = 3800;
    private static final String DESKTOP_USER_AGENT = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36";
    private static final String EXTRA_PIP_CONTROL_TYPE = "control_type";
    private static final float FOCUS_SCALE = 1.15f;
    private static final float FOCUS_SCALE_PLAY_BTN = 1.12f;
    public static final String FRAGMENT_TAG = "youtube_active_player";
    private static final int PIP_ACTION_FORWARD = 3;
    private static final int PIP_ACTION_PLAY_PAUSE = 1;
    private static final int PIP_ACTION_REWIND = 2;
    private static final String TAG = "YouTubePlayerFragment";
    private ImageButton btnBack;
    private MaterialButton btnErrorOpenYoutube;
    private MaterialButton btnErrorReturnBrowser;
    private MaterialButton btnErrorTryWeb;
    private ImageButton btnForward;
    private ImageButton btnMiniClose;
    private ImageButton btnMiniExpand;
    private ImageButton btnMiniPlayPause;
    private ImageButton btnNext;
    private MaterialButton btnOpenInYoutube;
    private ImageButton btnPip;
    private ImageButton btnPlayPause;
    private ImageButton btnPrev;
    private MaterialButton btnQuality;
    private ImageButton btnRewind;
    private MaterialButton btnSwitchEngine;
    private LinearLayout centerTransportControls;
    private String channelName;
    private float currentPlaybackSeconds;
    private WebView fallbackWebView;
    private boolean hasTriedIframeFallback;
    private Runnable hideHudRunnable;
    private Runnable initTimeoutRunnable;
    private WebView internalWebView;
    private boolean isDirectEmbedConfigured;
    private boolean isDirectEmbedReady;
    private boolean isIframeInitialized;
    private boolean isInPipMode;
    private boolean isMiniPlayerMode;
    private boolean isReloadingQuality;
    private boolean isTrailerMode;
    private boolean isUserSeeking;
    private boolean isYouTubeAdPlaying;
    private ImageView ivHudIcon;
    private PlayerConstants.PlaybackQuality lastReportedQuality;
    private long lastSavedProgressMs;
    private View layoutControls;
    private LinearLayout layoutError;
    private LinearLayout layoutHud;
    private View layoutMiniControls;
    private ViewTreeObserver.OnGlobalLayoutListener pendingInitLayoutListener;
    private boolean pipControlReceiverRegistered;
    private PlayerConstants.PlayerState playerState;
    private ProgressBar progressLoading;
    private Runnable qualityReloadRunnable;
    private FrameLayout rootContainer;
    private SeekBar seekBar;
    private GestureDetector touchGestureDetector;
    private TextView tvChannel;
    private TextView tvCurrentTime;
    private TextView tvDuration;
    private TextView tvErrorMessage;
    private TextView tvHudText;
    private TextView tvMiniTitle;
    private TextView tvQueueInfo;
    private TextView tvTitle;
    private float videoDurationSeconds;
    private String videoTitle;
    private YouTubePlayer youTubePlayer;
    private YouTubePlayerView youTubePlayerView;
    private String youtubeVideoId;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private final List<YouTubeQueueItem> videoQueue = new ArrayList();
    private int currentQueueIndex = -1;
    private List<String> availableQualityCodes = CollectionsKt.emptyList();
    private String lastLoggedDecodedDims = "";
    private int lastDisplayedSecond = -1;
    private final YouTubePlayerFragment$pipControlReceiver$1 pipControlReceiver = new BroadcastReceiver() { // from class: com.gunes.tv.YouTubePlayerFragment$pipControlReceiver$1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, "com.gunes.tv.action.YT_PIP_CONTROL")) {
                int intExtra = intent.getIntExtra("control_type", 0);
                if (intExtra == 1) {
                    this.this$0.togglePlayPause();
                } else if (intExtra == 2) {
                    this.this$0.seekRelative(-10.0f);
                } else {
                    if (intExtra != 3) {
                        return;
                    }
                    this.this$0.seekRelative(10.0f);
                }
            }
        }
    };
    private final List<QualityOption> qualityOptions = CollectionsKt.listOf((Object[]) new QualityOption[]{new QualityOption("hd1080", "1080p Full HD", "Yüksek Kalite"), new QualityOption(PlayerSettingsManager.DEF_YOUTUBE_TRAILER_QUALITY, "720p HD", "Önerilen TV"), new QualityOption("large", "480p SD", "Standart"), new QualityOption("medium", "360p", "Veri Tasarrufu"), new QualityOption("small", "240p", "Düşük Hız"), new QualityOption("auto", "Otomatik", "YouTube Varsayılanı")});
    private String selectedQualityCode = PlayerSettingsManager.DEF_YOUTUBE_TRAILER_QUALITY;
    private EngineMode currentEngine = EngineMode.DIRECT_EMBED;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private Runnable hideControlsRunnable = new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda9
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.hideControls();
        }
    };

    /* JADX INFO: compiled from: YouTubePlayerFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0082\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, d2 = {"Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;", "", "<init>", "(Ljava/lang/String;I)V", "DIRECT_EMBED", "IFRAME", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private enum EngineMode {
        DIRECT_EMBED,
        IFRAME;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<EngineMode> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: YouTubePlayerFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;
        public static final /* synthetic */ int[] $EnumSwitchMapping$2;

        static {
            int[] iArr = new int[PlayerConstants.PlayerState.values().length];
            try {
                iArr[PlayerConstants.PlayerState.PLAYING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[PlayerConstants.PlayerState.BUFFERING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[PlayerConstants.PlayerState.PAUSED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[PlayerConstants.PlayerState.ENDED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[PlayerConstants.PlaybackQuality.values().length];
            try {
                iArr2[PlayerConstants.PlaybackQuality.HIGH_RES.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[PlayerConstants.PlaybackQuality.HD1080.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[PlayerConstants.PlaybackQuality.HD720.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[PlayerConstants.PlaybackQuality.LARGE.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[PlayerConstants.PlaybackQuality.MEDIUM.ordinal()] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr2[PlayerConstants.PlaybackQuality.SMALL.ordinal()] = 6;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$1 = iArr2;
            int[] iArr3 = new int[EngineMode.values().length];
            try {
                iArr3[EngineMode.IFRAME.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                iArr3[EngineMode.DIRECT_EMBED.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            $EnumSwitchMapping$2 = iArr3;
        }
    }

    /* JADX INFO: renamed from: isMiniPlayerMode, reason: from getter */
    public final boolean getIsMiniPlayerMode() {
        return this.isMiniPlayerMode;
    }

    /* JADX INFO: compiled from: YouTubePlayerFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/YouTubePlayerFragment$QualityOption;", "", "code", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, MediaTrack.ROLE_SUBTITLE, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCode", "()Ljava/lang/String;", "getTitle", "getSubtitle", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class QualityOption {
        private final String code;
        private final String subtitle;
        private final String title;

        public static /* synthetic */ QualityOption copy$default(QualityOption qualityOption, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = qualityOption.code;
            }
            if ((i & 2) != 0) {
                str2 = qualityOption.title;
            }
            if ((i & 4) != 0) {
                str3 = qualityOption.subtitle;
            }
            return qualityOption.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getCode() {
            return this.code;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSubtitle() {
            return this.subtitle;
        }

        public final QualityOption copy(String code, String title, String subtitle) {
            Intrinsics.checkNotNullParameter(code, "code");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(subtitle, "subtitle");
            return new QualityOption(code, title, subtitle);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof QualityOption)) {
                return false;
            }
            QualityOption qualityOption = (QualityOption) other;
            return Intrinsics.areEqual(this.code, qualityOption.code) && Intrinsics.areEqual(this.title, qualityOption.title) && Intrinsics.areEqual(this.subtitle, qualityOption.subtitle);
        }

        public int hashCode() {
            return (((this.code.hashCode() * 31) + this.title.hashCode()) * 31) + this.subtitle.hashCode();
        }

        public String toString() {
            return "QualityOption(code=" + this.code + ", title=" + this.title + ", subtitle=" + this.subtitle + ")";
        }

        public QualityOption(String code, String title, String subtitle) {
            Intrinsics.checkNotNullParameter(code, "code");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(subtitle, "subtitle");
            this.code = code;
            this.title = title;
            this.subtitle = subtitle;
        }

        public final String getCode() {
            return this.code;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSubtitle() {
            return this.subtitle;
        }
    }

    /* JADX INFO: compiled from: YouTubePlayerFragment.kt */
    @Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003JN\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00052\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u00052\u001c\b\u0002\u0010\u001d\u001a\u0016\u0012\u0004\u0012\u00020\u001f\u0018\u00010\u001ej\n\u0012\u0004\u0012\u00020\u001f\u0018\u0001` 2\b\b\u0002\u0010!\u001a\u00020\"R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082T¢\u0006\u0002\n\u0000¨\u0006#"}, d2 = {"Lcom/gunes/tv/YouTubePlayerFragment$Companion;", "", "<init>", "()V", "FRAGMENT_TAG", "", "ARG_VIDEO_ID", "ARG_TITLE", "ARG_CHANNEL", "ARG_QUEUE", "ARG_IS_TRAILER", "TAG", "AUTO_HIDE_CONTROLS_DELAY_MS", "", "FOCUS_SCALE", "", "FOCUS_SCALE_PLAY_BTN", "DESKTOP_USER_AGENT", "ACTION_YT_PIP_CONTROL", "EXTRA_PIP_CONTROL_TYPE", "PIP_ACTION_PLAY_PAUSE", "", "PIP_ACTION_REWIND", "PIP_ACTION_FORWARD", "newInstance", "Lcom/gunes/tv/YouTubePlayerFragment;", "videoId", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "queue", "Ljava/util/ArrayList;", "Lcom/gunes/tv/YouTubeQueueItem;", "Lkotlin/collections/ArrayList;", "isTrailer", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ YouTubePlayerFragment newInstance$default(Companion companion, String str, String str2, String str3, ArrayList arrayList, boolean z, int i, Object obj) {
            if ((i & 2) != 0) {
                str2 = null;
            }
            if ((i & 4) != 0) {
                str3 = null;
            }
            if ((i & 8) != 0) {
                arrayList = null;
            }
            if ((i & 16) != 0) {
                z = false;
            }
            return companion.newInstance(str, str2, str3, arrayList, z);
        }

        public final YouTubePlayerFragment newInstance(String videoId, String title, String channelName, ArrayList<YouTubeQueueItem> queue, boolean isTrailer) {
            Intrinsics.checkNotNullParameter(videoId, "videoId");
            YouTubePlayerFragment youTubePlayerFragment = new YouTubePlayerFragment();
            Bundle bundle = new Bundle();
            bundle.putString(YouTubePlayerFragment.ARG_VIDEO_ID, videoId);
            bundle.putString(YouTubePlayerFragment.ARG_TITLE, title);
            bundle.putString(YouTubePlayerFragment.ARG_CHANNEL, channelName);
            bundle.putBoolean(YouTubePlayerFragment.ARG_IS_TRAILER, isTrailer);
            ArrayList<YouTubeQueueItem> arrayList = queue;
            if (arrayList != null && !arrayList.isEmpty()) {
                bundle.putParcelableArrayList(YouTubePlayerFragment.ARG_QUEUE, queue);
            }
            youTubePlayerFragment.setArguments(bundle);
            return youTubePlayerFragment;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        String string = arguments != null ? arguments.getString(ARG_VIDEO_ID) : null;
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(string);
        if (strExtractVideoId == null) {
            strExtractVideoId = string;
        }
        this.youtubeVideoId = strExtractVideoId;
        Bundle arguments2 = getArguments();
        this.videoTitle = arguments2 != null ? arguments2.getString(ARG_TITLE) : null;
        Bundle arguments3 = getArguments();
        this.channelName = arguments3 != null ? arguments3.getString(ARG_CHANNEL) : null;
        Bundle arguments4 = getArguments();
        this.isTrailerMode = arguments4 != null ? arguments4.getBoolean(ARG_IS_TRAILER, false) : false;
        Bundle arguments5 = getArguments();
        setupQueue(this.youtubeVideoId, this.videoTitle, this.channelName, arguments5 != null ? arguments5.getParcelableArrayList(ARG_QUEUE) : null);
        Log.d(TAG, "onCreate: rawVideoId=" + string + " -> parsedVideoId=" + this.youtubeVideoId + ", title=" + this.videoTitle + ", queue=" + this.videoQueue.size());
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        View viewInflate = inflater.inflate(R.layout.fragment_youtube_player, container, false);
        View viewFindViewById = viewInflate.findViewById(R.id.layout_youtube_root);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.rootContainer = (FrameLayout) viewFindViewById;
        View viewFindViewById2 = viewInflate.findViewById(R.id.youtube_player_view);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.youTubePlayerView = (YouTubePlayerView) viewFindViewById2;
        View viewFindViewById3 = viewInflate.findViewById(R.id.webview_youtube_fallback);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.fallbackWebView = (WebView) viewFindViewById3;
        View viewFindViewById4 = viewInflate.findViewById(R.id.progress_youtube_loading);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.progressLoading = (ProgressBar) viewFindViewById4;
        View viewFindViewById5 = viewInflate.findViewById(R.id.layout_youtube_controls);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.layoutControls = viewFindViewById5;
        View viewFindViewById6 = viewInflate.findViewById(R.id.layout_youtube_error);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        this.layoutError = (LinearLayout) viewFindViewById6;
        View viewFindViewById7 = viewInflate.findViewById(R.id.tv_youtube_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
        this.tvTitle = (TextView) viewFindViewById7;
        View viewFindViewById8 = viewInflate.findViewById(R.id.tv_youtube_channel);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById8, "findViewById(...)");
        this.tvChannel = (TextView) viewFindViewById8;
        View viewFindViewById9 = viewInflate.findViewById(R.id.btnback_youtube);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById9, "findViewById(...)");
        this.btnBack = (ImageButton) viewFindViewById9;
        View viewFindViewById10 = viewInflate.findViewById(R.id.btn_youtube_pip);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById10, "findViewById(...)");
        this.btnPip = (ImageButton) viewFindViewById10;
        View viewFindViewById11 = viewInflate.findViewById(R.id.btn_youtube_quality);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById11, "findViewById(...)");
        this.btnQuality = (MaterialButton) viewFindViewById11;
        View viewFindViewById12 = viewInflate.findViewById(R.id.btn_open_in_youtube);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById12, "findViewById(...)");
        this.btnOpenInYoutube = (MaterialButton) viewFindViewById12;
        View viewFindViewById13 = viewInflate.findViewById(R.id.btn_switch_engine);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById13, "findViewById(...)");
        this.btnSwitchEngine = (MaterialButton) viewFindViewById13;
        View viewFindViewById14 = viewInflate.findViewById(R.id.tv_youtube_error_message);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById14, "findViewById(...)");
        this.tvErrorMessage = (TextView) viewFindViewById14;
        View viewFindViewById15 = viewInflate.findViewById(R.id.btn_error_try_web);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById15, "findViewById(...)");
        this.btnErrorTryWeb = (MaterialButton) viewFindViewById15;
        View viewFindViewById16 = viewInflate.findViewById(R.id.btn_error_open_youtube);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById16, "findViewById(...)");
        this.btnErrorOpenYoutube = (MaterialButton) viewFindViewById16;
        View viewFindViewById17 = viewInflate.findViewById(R.id.btn_error_return_browser);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById17, "findViewById(...)");
        this.btnErrorReturnBrowser = (MaterialButton) viewFindViewById17;
        View viewFindViewById18 = viewInflate.findViewById(R.id.center_transport_controls);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById18, "findViewById(...)");
        this.centerTransportControls = (LinearLayout) viewFindViewById18;
        View viewFindViewById19 = viewInflate.findViewById(R.id.btn_youtube_prev);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById19, "findViewById(...)");
        this.btnPrev = (ImageButton) viewFindViewById19;
        View viewFindViewById20 = viewInflate.findViewById(R.id.btn_youtube_rewind);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById20, "findViewById(...)");
        this.btnRewind = (ImageButton) viewFindViewById20;
        View viewFindViewById21 = viewInflate.findViewById(R.id.btn_youtube_play_pause);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById21, "findViewById(...)");
        this.btnPlayPause = (ImageButton) viewFindViewById21;
        View viewFindViewById22 = viewInflate.findViewById(R.id.btn_youtube_forward);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById22, "findViewById(...)");
        this.btnForward = (ImageButton) viewFindViewById22;
        View viewFindViewById23 = viewInflate.findViewById(R.id.btn_youtube_next);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById23, "findViewById(...)");
        this.btnNext = (ImageButton) viewFindViewById23;
        View viewFindViewById24 = viewInflate.findViewById(R.id.seekbar_youtube);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById24, "findViewById(...)");
        this.seekBar = (SeekBar) viewFindViewById24;
        View viewFindViewById25 = viewInflate.findViewById(R.id.tv_youtube_current_time);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById25, "findViewById(...)");
        this.tvCurrentTime = (TextView) viewFindViewById25;
        View viewFindViewById26 = viewInflate.findViewById(R.id.tv_youtube_duration);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById26, "findViewById(...)");
        this.tvDuration = (TextView) viewFindViewById26;
        View viewFindViewById27 = viewInflate.findViewById(R.id.tv_youtube_queue_info);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById27, "findViewById(...)");
        this.tvQueueInfo = (TextView) viewFindViewById27;
        View viewFindViewById28 = viewInflate.findViewById(R.id.layout_youtube_hud);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById28, "findViewById(...)");
        this.layoutHud = (LinearLayout) viewFindViewById28;
        View viewFindViewById29 = viewInflate.findViewById(R.id.iv_youtube_hud_icon);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById29, "findViewById(...)");
        this.ivHudIcon = (ImageView) viewFindViewById29;
        View viewFindViewById30 = viewInflate.findViewById(R.id.tv_youtube_hud_text);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById30, "findViewById(...)");
        this.tvHudText = (TextView) viewFindViewById30;
        View viewFindViewById31 = viewInflate.findViewById(R.id.layout_youtube_mini_controls);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById31, "findViewById(...)");
        this.layoutMiniControls = viewFindViewById31;
        View viewFindViewById32 = viewInflate.findViewById(R.id.tv_youtube_mini_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById32, "findViewById(...)");
        this.tvMiniTitle = (TextView) viewFindViewById32;
        View viewFindViewById33 = viewInflate.findViewById(R.id.btn_youtube_mini_play_pause);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById33, "findViewById(...)");
        this.btnMiniPlayPause = (ImageButton) viewFindViewById33;
        View viewFindViewById34 = viewInflate.findViewById(R.id.btn_youtube_mini_expand);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById34, "findViewById(...)");
        this.btnMiniExpand = (ImageButton) viewFindViewById34;
        View viewFindViewById35 = viewInflate.findViewById(R.id.btn_youtube_mini_close);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById35, "findViewById(...)");
        this.btnMiniClose = (ImageButton) viewFindViewById35;
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        String youTubeTrailerQuality;
        View viewFindViewById;
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        FragmentActivity activity = getActivity();
        if (activity != null && (viewFindViewById = activity.findViewById(R.id.bottom_navigation)) != null) {
            viewFindViewById.setVisibility(8);
        }
        registerPipControlReceiver();
        updateHeaderAndQueueUi();
        Context context = getContext();
        if (context == null || (youTubeTrailerQuality = PlayerSettingsManager.INSTANCE.getYouTubeTrailerQuality(context)) == null) {
            youTubeTrailerQuality = PlayerSettingsManager.DEF_YOUTUBE_TRAILER_QUALITY;
        }
        this.selectedQualityCode = youTubeTrailerQuality;
        MaterialButton materialButton = this.btnQuality;
        FrameLayout frameLayout = null;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
            materialButton = null;
        }
        materialButton.setText(getQualityTitle(youTubeTrailerQuality));
        YouTubePlayerView youTubePlayerView = this.youTubePlayerView;
        if (youTubePlayerView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            youTubePlayerView = null;
        }
        youTubePlayerView.setVisibility(8);
        WebView webView = this.fallbackWebView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView = null;
        }
        webView.setVisibility(0);
        FrameLayout frameLayout2 = this.rootContainer;
        if (frameLayout2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
        } else {
            frameLayout = frameLayout2;
        }
        frameLayout.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda16
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view2, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                YouTubePlayerFragment.onViewCreated$lambda$1(this.f$0, view2, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        setupListeners(view);
        setupTvFocusIndicators();
        String str = this.youtubeVideoId;
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            showError("Geçerli bir YouTube video kimliği bulunamadı.");
            return;
        }
        Context context2 = getContext();
        if (context2 != null) {
            clearStaleYouTubeWebStorageOnce(context2);
        }
        startPlayerWhenLaidOut(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$1(final YouTubePlayerFragment youTubePlayerFragment, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i3 - i == i7 - i5 && i4 - i2 == i8 - i6) {
            return;
        }
        FrameLayout frameLayout = youTubePlayerFragment.rootContainer;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout = null;
        }
        frameLayout.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                YouTubePlayerFragment.onViewCreated$lambda$1$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$1$0(YouTubePlayerFragment youTubePlayerFragment) {
        if (youTubePlayerFragment.isAdded()) {
            youTubePlayerFragment.applyNativeViewportQuality();
        }
    }

    private final void clearStaleYouTubeWebStorageOnce(Context ctx) {
        SharedPreferences sharedPreferences = ctx.getSharedPreferences("youtube_player_prefs", 0);
        if (sharedPreferences.getBoolean("cleared_yt_storage_v2", false)) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubePlayerFragment youTubePlayerFragment = this;
            WebStorage webStorage = WebStorage.getInstance();
            webStorage.deleteOrigin("https://www.youtube.com");
            webStorage.deleteOrigin("https://www.youtube.com/");
            webStorage.deleteOrigin("https://com.gunes.tv");
            webStorage.deleteOrigin("https://com.gunes.tv/");
            Result.m11376constructorimpl(Integer.valueOf(Log.i(TAG, "Eski YouTube WebStorage önbelleği (yt-player-quality) temizlendi (v2)")));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        sharedPreferences.edit().putBoolean("cleared_yt_storage_v2", true).apply();
    }

    private final void startPlayerWhenLaidOut(final String videoId) {
        FrameLayout frameLayout = this.rootContainer;
        FrameLayout frameLayout2 = null;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout = null;
        }
        if (frameLayout.getWidth() > 0) {
            FrameLayout frameLayout3 = this.rootContainer;
            if (frameLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout3 = null;
            }
            if (frameLayout3.getHeight() > 0) {
                applyNativeViewportQuality();
                FrameLayout frameLayout4 = this.rootContainer;
                if (frameLayout4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                } else {
                    frameLayout2 = frameLayout4;
                }
                frameLayout2.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda45
                    @Override // java.lang.Runnable
                    public final void run() {
                        YouTubePlayerFragment.startPlayerWhenLaidOut$lambda$0(this.f$0, videoId);
                    }
                });
                return;
            }
        }
        YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1 youTubePlayerFragment$startPlayerWhenLaidOut$listener$1 = new YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1(this, videoId);
        this.pendingInitLayoutListener = youTubePlayerFragment$startPlayerWhenLaidOut$listener$1;
        FrameLayout frameLayout5 = this.rootContainer;
        if (frameLayout5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
        } else {
            frameLayout2 = frameLayout5;
        }
        frameLayout2.getViewTreeObserver().addOnGlobalLayoutListener(youTubePlayerFragment$startPlayerWhenLaidOut$listener$1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startPlayerWhenLaidOut$lambda$0(YouTubePlayerFragment youTubePlayerFragment, String str) {
        if (!youTubePlayerFragment.isAdded() || youTubePlayerFragment.isDirectEmbedReady || youTubePlayerFragment.isIframeInitialized) {
            return;
        }
        String str2 = youTubePlayerFragment.youtubeVideoId;
        if (str2 != null) {
            str = str2;
        }
        startDirectEmbedPlayer$default(youTubePlayerFragment, str, null, 2, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void playVideo$default(YouTubePlayerFragment youTubePlayerFragment, String str, String str2, String str3, List list, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = null;
        }
        if ((i & 8) != 0) {
            list = null;
        }
        if ((i & 16) != 0) {
            z = false;
        }
        youTubePlayerFragment.playVideo(str, str2, str3, list, z);
    }

    public final void playVideo(String videoId, String title, String channelName, List<YouTubeQueueItem> queue, boolean isTrailer) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(videoId);
        if (strExtractVideoId == null) {
            strExtractVideoId = StringsKt.trim((CharSequence) videoId).toString();
        }
        if (StringsKt.isBlank(strExtractVideoId)) {
            return;
        }
        saveCurrentPlaybackProgress(true);
        this.youtubeVideoId = strExtractVideoId;
        this.videoTitle = title;
        this.channelName = channelName;
        this.isTrailerMode = isTrailer;
        this.currentPlaybackSeconds = 0.0f;
        this.videoDurationSeconds = 0.0f;
        this.hasTriedIframeFallback = false;
        List<YouTubeQueueItem> list = queue;
        if (list != null && !list.isEmpty()) {
            setupQueue(strExtractVideoId, title, channelName, queue);
        } else {
            Iterator<YouTubeQueueItem> it = this.videoQueue.iterator();
            int i = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                } else if (Intrinsics.areEqual(it.next().getVideoId(), strExtractVideoId)) {
                    break;
                } else {
                    i++;
                }
            }
            if (i >= 0) {
                this.currentQueueIndex = i;
            } else {
                setupQueue(strExtractVideoId, title, channelName, null);
            }
        }
        if (this.isMiniPlayerMode) {
            setMiniPlayerMode(false);
        }
        updateHeaderAndQueueUi();
        resetProgressUi();
        Context context = getContext();
        loadVideoWarmOrCold(strExtractVideoId, context != null ? YouTubeLibraryManager.INSTANCE.getResumePositionSec(context, strExtractVideoId) : 0.0f, true);
    }

    private final void loadVideoWarmOrCold(final String cleanId, final float resumeSec, final boolean showResumeHud) {
        this.availableQualityCodes = CollectionsKt.emptyList();
        this.lastLoggedDecodedDims = "";
        this.isYouTubeAdPlaying = false;
        ProgressBar progressBar = null;
        WebView webView = null;
        if (this.currentEngine == EngineMode.DIRECT_EMBED && this.isDirectEmbedReady) {
            LinearLayout linearLayout = this.layoutError;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout = null;
            }
            linearLayout.setVisibility(8);
            ProgressBar progressBar2 = this.progressLoading;
            if (progressBar2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
                progressBar2 = null;
            }
            progressBar2.setVisibility(0);
            String strReplace$default = StringsKt.replace$default(cleanId, "'", "", false, 4, (Object) null);
            String strTrimIndent = StringsKt.trimIndent("\n                (function(){\n                    try {\n                        var mp = document.getElementById('movie_player');\n                        if (!mp || typeof mp.loadVideoById !== 'function') return 'not_ready';\n                        window.__gunesCurrentVideoId = '" + strReplace$default + "';\n                        window.__gunesAppliedQualityForVideo = '';\n                        mp.loadVideoById({ videoId: '" + strReplace$default + "', startSeconds: " + resumeSec + " });\n                        return 'ok';\n                    } catch(e) {\n                        return 'not_ready';\n                    }\n                })();\n            ");
            WebView webView2 = this.fallbackWebView;
            if (webView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            } else {
                webView = webView2;
            }
            webView.evaluateJavascript(strTrimIndent, new ValueCallback() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda48
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    YouTubePlayerFragment.loadVideoWarmOrCold$lambda$0(this.f$0, cleanId, resumeSec, showResumeHud, (String) obj);
                }
            });
            return;
        }
        if (this.currentEngine == EngineMode.IFRAME && this.youTubePlayer != null) {
            LinearLayout linearLayout2 = this.layoutError;
            if (linearLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout2 = null;
            }
            linearLayout2.setVisibility(8);
            ProgressBar progressBar3 = this.progressLoading;
            if (progressBar3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
            } else {
                progressBar = progressBar3;
            }
            progressBar.setVisibility(0);
            YouTubePlayer youTubePlayer = this.youTubePlayer;
            if (youTubePlayer != null) {
                youTubePlayer.loadVideo(cleanId, resumeSec);
            }
            if (!showResumeHud || resumeSec < 5.0f) {
                return;
            }
            showHudFeedback(R.drawable.ic_play_arrow_24, "Kaldığı yerden: " + formatTimeSec(resumeSec));
            return;
        }
        startDirectEmbedPlayer(cleanId, Float.valueOf(resumeSec));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadVideoWarmOrCold$lambda$0(YouTubePlayerFragment youTubePlayerFragment, String str, float f, boolean z, String str2) {
        if (youTubePlayerFragment.isAdded()) {
            if (str2 == null || !StringsKt.contains$default((CharSequence) str2, (CharSequence) "ok", false, 2, (Object) null)) {
                youTubePlayerFragment.startDirectEmbedPlayer(str, Float.valueOf(f));
                return;
            }
            youTubePlayerFragment.schedulePlaybackStartTimeout(str, 15000L);
            if (!z || f < 5.0f) {
                return;
            }
            youTubePlayerFragment.showHudFeedback(R.drawable.ic_play_arrow_24, "Kaldığı yerden: " + youTubePlayerFragment.formatTimeSec(f));
        }
    }

    private final void setupQueue(String videoId, String title, String channel, List<YouTubeQueueItem> incomingQueue) {
        this.videoQueue.clear();
        List<YouTubeQueueItem> list = incomingQueue;
        if (list != null && !list.isEmpty()) {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            for (YouTubeQueueItem youTubeQueueItem : incomingQueue) {
                String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(youTubeQueueItem.getVideoId());
                if (strExtractVideoId == null) {
                    strExtractVideoId = StringsKt.trim((CharSequence) youTubeQueueItem.getVideoId()).toString();
                }
                String str = strExtractVideoId;
                if (str.length() == 11 && linkedHashSet.add(str)) {
                    this.videoQueue.add(YouTubeQueueItem.copy$default(youTubeQueueItem, str, null, null, 6, null));
                }
            }
        }
        String str2 = videoId;
        int i = -1;
        if (str2 == null || StringsKt.isBlank(str2)) {
            this.currentQueueIndex = -1;
            return;
        }
        Iterator<YouTubeQueueItem> it = this.videoQueue.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            if (Intrinsics.areEqual(it.next().getVideoId(), videoId)) {
                i = i2;
                break;
            }
            i2++;
        }
        if (i >= 0) {
            this.currentQueueIndex = i;
            YouTubeQueueItem youTubeQueueItem2 = this.videoQueue.get(i);
            String str3 = this.videoTitle;
            if ((str3 == null || StringsKt.isBlank(str3)) && !StringsKt.isBlank(youTubeQueueItem2.getTitle())) {
                this.videoTitle = youTubeQueueItem2.getTitle();
            }
            String str4 = this.channelName;
            if ((str4 == null || StringsKt.isBlank(str4)) && !StringsKt.isBlank(youTubeQueueItem2.getChannelName())) {
                this.channelName = youTubeQueueItem2.getChannelName();
                return;
            }
            return;
        }
        List<YouTubeQueueItem> list2 = this.videoQueue;
        if (title == null) {
            title = "";
        }
        String str5 = title;
        if (StringsKt.isBlank(str5)) {
            str5 = "YouTube Video";
        }
        String str6 = str5;
        if (channel == null) {
            channel = "";
        }
        list2.add(0, new YouTubeQueueItem(videoId, str6, channel));
        this.currentQueueIndex = 0;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0046  */
    /* JADX WARN: Code duplicated, block: B:22:0x004a  */
    /* JADX WARN: Code duplicated, block: B:23:0x004c  */
    /* JADX WARN: Code duplicated, block: B:26:0x0056  */
    private final void updateHeaderAndQueueUi() {
        if (this.tvTitle == null) {
            return;
        }
        String str = this.videoTitle;
        TextView textView = null;
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        if (string == null) {
            string = "";
        }
        if (this.isTrailerMode) {
            String str2 = string;
            if (!StringsKt.isBlank(str2)) {
                if (!StringsKt.contains((CharSequence) str2, (CharSequence) "Fragman", true)) {
                    string = string + " (Fragman)";
                }
            } else if (this.isTrailerMode) {
                string = "Fragman";
            } else if (StringsKt.isBlank(string)) {
                string = "YouTube";
            }
        } else if (this.isTrailerMode) {
            string = "Fragman";
        } else if (StringsKt.isBlank(string)) {
            string = "YouTube";
        }
        TextView textView2 = this.tvTitle;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvTitle");
            textView2 = null;
        }
        String str3 = string;
        textView2.setText(str3);
        TextView textView3 = this.tvMiniTitle;
        if (textView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvMiniTitle");
            textView3 = null;
        }
        textView3.setText(str3);
        String str4 = this.channelName;
        String string2 = str4 != null ? StringsKt.trim((CharSequence) str4).toString() : null;
        String str5 = string2 != null ? string2 : "";
        if (!StringsKt.isBlank(str5)) {
            TextView textView4 = this.tvChannel;
            if (textView4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvChannel");
                textView4 = null;
            }
            textView4.setText(str5);
            TextView textView5 = this.tvChannel;
            if (textView5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvChannel");
                textView5 = null;
            }
            textView5.setVisibility(0);
        } else {
            TextView textView6 = this.tvChannel;
            if (textView6 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvChannel");
                textView6 = null;
            }
            textView6.setVisibility(8);
        }
        boolean zHasPreviousInQueue = hasPreviousInQueue();
        boolean zHasNextInQueue = hasNextInQueue();
        ImageButton imageButton = this.btnPrev;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPrev");
            imageButton = null;
        }
        imageButton.setVisibility(zHasPreviousInQueue ? 0 : 8);
        ImageButton imageButton2 = this.btnNext;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnNext");
            imageButton2 = null;
        }
        imageButton2.setVisibility(zHasNextInQueue ? 0 : 8);
        if (zHasNextInQueue) {
            YouTubeQueueItem youTubeQueueItem = this.videoQueue.get(this.currentQueueIndex + 1);
            TextView textView7 = this.tvQueueInfo;
            if (textView7 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvQueueInfo");
                textView7 = null;
            }
            int i = this.currentQueueIndex + 2;
            int size = this.videoQueue.size();
            String title = youTubeQueueItem.getTitle();
            if (StringsKt.isBlank(title)) {
                title = "Sonraki Video";
            }
            textView7.setText("Sıradaki (" + i + "/" + size + "): " + ((Object) title));
            TextView textView8 = this.tvQueueInfo;
            if (textView8 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvQueueInfo");
            } else {
                textView = textView8;
            }
            textView.setVisibility(0);
            return;
        }
        if (this.videoQueue.size() > 1 && this.currentQueueIndex >= 0) {
            TextView textView9 = this.tvQueueInfo;
            if (textView9 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvQueueInfo");
                textView9 = null;
            }
            textView9.setText("Oynatma sırası: " + (this.currentQueueIndex + 1) + "/" + this.videoQueue.size());
            TextView textView10 = this.tvQueueInfo;
            if (textView10 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvQueueInfo");
            } else {
                textView = textView10;
            }
            textView.setVisibility(0);
            return;
        }
        TextView textView11 = this.tvQueueInfo;
        if (textView11 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvQueueInfo");
        } else {
            textView = textView11;
        }
        textView.setVisibility(8);
    }

    private final void resetProgressUi() {
        this.lastDisplayedSecond = -1;
        SeekBar seekBar = this.seekBar;
        if (seekBar == null) {
            return;
        }
        TextView textView = null;
        if (seekBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("seekBar");
            seekBar = null;
        }
        seekBar.setProgress(0);
        TextView textView2 = this.tvCurrentTime;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvCurrentTime");
            textView2 = null;
        }
        textView2.setText("00:00");
        TextView textView3 = this.tvDuration;
        if (textView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvDuration");
        } else {
            textView = textView3;
        }
        textView.setText("00:00");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void syncProgressUi(float second) {
        int iCoerceAtLeast;
        if (this.tvCurrentTime == null || this.isUserSeeking || (iCoerceAtLeast = RangesKt.coerceAtLeast((int) second, 0)) == this.lastDisplayedSecond) {
            return;
        }
        this.lastDisplayedSecond = iCoerceAtLeast;
        TextView textView = this.tvCurrentTime;
        SeekBar seekBar = null;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvCurrentTime");
            textView = null;
        }
        textView.setText(formatTimeSec(second));
        float f = this.videoDurationSeconds;
        if (f > 1.0f) {
            int iCoerceIn = RangesKt.coerceIn((int) ((second / f) * 1000.0f), 0, 1000);
            SeekBar seekBar2 = this.seekBar;
            if (seekBar2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("seekBar");
            } else {
                seekBar = seekBar2;
            }
            seekBar.setProgress(iCoerceIn);
        }
    }

    private final boolean hasPreviousInQueue() {
        return this.currentQueueIndex > 0 && this.videoQueue.size() > 1;
    }

    private final boolean hasNextInQueue() {
        int i = this.currentQueueIndex;
        return i >= 0 && i + 1 < this.videoQueue.size();
    }

    private final void playPreviousInQueue() {
        if (hasPreviousInQueue()) {
            YouTubeQueueItem youTubeQueueItem = this.videoQueue.get(this.currentQueueIndex - 1);
            this.currentQueueIndex--;
            showHudFeedback(R.drawable.ic_notif_skip_prev, "Önceki Video");
            loadQueueItemAtCurrentIndex(youTubeQueueItem);
        }
    }

    private final void playNextInQueue() {
        if (hasNextInQueue()) {
            YouTubeQueueItem youTubeQueueItem = this.videoQueue.get(this.currentQueueIndex + 1);
            this.currentQueueIndex++;
            showHudFeedback(R.drawable.ic_notif_skip_next, "Sonraki Video");
            loadQueueItemAtCurrentIndex(youTubeQueueItem);
        }
    }

    private final void loadQueueItemAtCurrentIndex(YouTubeQueueItem item) {
        saveCurrentPlaybackProgress(true);
        this.youtubeVideoId = item.getVideoId();
        this.videoTitle = item.getTitle();
        this.channelName = item.getChannelName();
        this.currentPlaybackSeconds = 0.0f;
        this.videoDurationSeconds = 0.0f;
        this.hasTriedIframeFallback = false;
        updateHeaderAndQueueUi();
        resetProgressUi();
        Context context = getContext();
        loadVideoWarmOrCold(item.getVideoId(), context != null ? YouTubeLibraryManager.INSTANCE.getResumePositionSec(context, item.getVideoId()) : 0.0f, false);
    }

    static /* synthetic */ void saveCurrentPlaybackProgress$default(YouTubePlayerFragment youTubePlayerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        youTubePlayerFragment.saveCurrentPlaybackProgress(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void saveCurrentPlaybackProgress(boolean force) {
        String str;
        Context context = getContext();
        if (context == null || (str = this.youtubeVideoId) == null || this.isTrailerMode) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (force || jCurrentTimeMillis - this.lastSavedProgressMs >= 5000) {
            if (this.currentPlaybackSeconds >= 2.0f || force) {
                this.lastSavedProgressMs = jCurrentTimeMillis;
                YouTubeLibraryManager youTubeLibraryManager = YouTubeLibraryManager.INSTANCE;
                String str2 = this.videoTitle;
                if (str2 == null) {
                    str2 = "";
                }
                String str3 = str2;
                if (StringsKt.isBlank(str3)) {
                    TextView textView = this.tvTitle;
                    if (textView == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvTitle");
                        textView = null;
                    }
                    CharSequence text = textView.getText();
                    String string = text != null ? text.toString() : null;
                    str3 = string == null ? "" : string;
                }
                String str4 = str3;
                String str5 = this.channelName;
                if (str5 == null) {
                    str5 = "";
                }
                youTubeLibraryManager.saveProgress(context, str, str4, str5, this.currentPlaybackSeconds, this.videoDurationSeconds);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String formatTimeSec(float totalSeconds) {
        int iCoerceAtLeast = RangesKt.coerceAtLeast((int) totalSeconds, 0);
        int i = iCoerceAtLeast / 3600;
        int i2 = (iCoerceAtLeast % 3600) / 60;
        int i3 = iCoerceAtLeast % 60;
        if (i > 0) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%d:%02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i3)}, 3));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
        String str2 = String.format(Locale.US, "%02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i2), Integer.valueOf(i3)}, 2));
        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
        return str2;
    }

    private final String getQualityTitle(String code) {
        Object next;
        String title;
        Iterator<T> it = this.qualityOptions.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((QualityOption) next).getCode(), code));
        QualityOption qualityOption = (QualityOption) next;
        return (qualityOption == null || (title = qualityOption.getTitle()) == null) ? "720p HD" : title;
    }

    private final void setupListeners(final View rootView) {
        ImageButton imageButton = this.btnBack;
        MaterialButton materialButton = null;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBack");
            imageButton = null;
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.closePlayer();
            }
        });
        ImageButton imageButton2 = this.btnPip;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPip");
            imageButton2 = null;
        }
        imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.handlePipOrMiniButtonClick();
            }
        });
        MaterialButton materialButton2 = this.btnQuality;
        if (materialButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
            materialButton2 = null;
        }
        materialButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showQualitySelectionDialog();
            }
        });
        MaterialButton materialButton3 = this.btnOpenInYoutube;
        if (materialButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnOpenInYoutube");
            materialButton3 = null;
        }
        materialButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.openExternalYouTubeApp();
            }
        });
        MaterialButton materialButton4 = this.btnSwitchEngine;
        if (materialButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
            materialButton4 = null;
        }
        materialButton4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubePlayerFragment.setupListeners$lambda$4(this.f$0, view);
            }
        });
        ImageButton imageButton3 = this.btnPrev;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPrev");
            imageButton3 = null;
        }
        imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubePlayerFragment.setupListeners$lambda$5(this.f$0, view);
            }
        });
        ImageButton imageButton4 = this.btnRewind;
        if (imageButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRewind");
            imageButton4 = null;
        }
        imageButton4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubePlayerFragment.setupListeners$lambda$6(this.f$0, view);
            }
        });
        ImageButton imageButton5 = this.btnPlayPause;
        if (imageButton5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            imageButton5 = null;
        }
        imageButton5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubePlayerFragment.setupListeners$lambda$7(this.f$0, view);
            }
        });
        ImageButton imageButton6 = this.btnForward;
        if (imageButton6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnForward");
            imageButton6 = null;
        }
        imageButton6.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubePlayerFragment.setupListeners$lambda$8(this.f$0, view);
            }
        });
        ImageButton imageButton7 = this.btnNext;
        if (imageButton7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnNext");
            imageButton7 = null;
        }
        imageButton7.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubePlayerFragment.setupListeners$lambda$9(this.f$0, view);
            }
        });
        ImageButton imageButton8 = this.btnMiniPlayPause;
        if (imageButton8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnMiniPlayPause");
            imageButton8 = null;
        }
        imageButton8.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.togglePlayPause();
            }
        });
        ImageButton imageButton9 = this.btnMiniExpand;
        if (imageButton9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnMiniExpand");
            imageButton9 = null;
        }
        imageButton9.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.setMiniPlayerMode(false);
            }
        });
        ImageButton imageButton10 = this.btnMiniClose;
        if (imageButton10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnMiniClose");
            imageButton10 = null;
        }
        imageButton10.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.closePlayer();
            }
        });
        View view = this.layoutMiniControls;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutMiniControls");
            view = null;
        }
        view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.setMiniPlayerMode(false);
            }
        });
        SeekBar seekBar = this.seekBar;
        if (seekBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("seekBar");
            seekBar = null;
        }
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.gunes.tv.YouTubePlayerFragment.setupListeners.15
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar sb, int progress, boolean fromUser) {
                if (!fromUser || YouTubePlayerFragment.this.videoDurationSeconds <= 1.0f) {
                    return;
                }
                float f = (progress / 1000.0f) * YouTubePlayerFragment.this.videoDurationSeconds;
                TextView textView = YouTubePlayerFragment.this.tvCurrentTime;
                if (textView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvCurrentTime");
                    textView = null;
                }
                textView.setText(YouTubePlayerFragment.this.formatTimeSec(f));
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar sb) {
                YouTubePlayerFragment.this.isUserSeeking = true;
                YouTubePlayerFragment.this.mainHandler.removeCallbacks(YouTubePlayerFragment.this.hideControlsRunnable);
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar sb) {
                YouTubePlayerFragment.this.isUserSeeking = false;
                if (YouTubePlayerFragment.this.videoDurationSeconds > 1.0f && sb != null) {
                    YouTubePlayerFragment.this.seekToAbsolute((sb.getProgress() / 1000.0f) * YouTubePlayerFragment.this.videoDurationSeconds);
                }
                YouTubePlayerFragment.this.resetControlsTimer();
            }
        });
        MaterialButton materialButton5 = this.btnErrorTryWeb;
        if (materialButton5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorTryWeb");
            materialButton5 = null;
        }
        materialButton5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                YouTubePlayerFragment.setupListeners$lambda$14(this.f$0, view2);
            }
        });
        MaterialButton materialButton6 = this.btnErrorOpenYoutube;
        if (materialButton6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorOpenYoutube");
            materialButton6 = null;
        }
        materialButton6.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda23
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.openExternalYouTubeApp();
            }
        });
        MaterialButton materialButton7 = this.btnErrorReturnBrowser;
        if (materialButton7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorReturnBrowser");
        } else {
            materialButton = materialButton7;
        }
        materialButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.closePlayer();
            }
        });
        final GestureDetector gestureDetector = new GestureDetector(requireContext(), new GestureDetector.SimpleOnGestureListener() { // from class: com.gunes.tv.YouTubePlayerFragment$setupListeners$gestureDetector$1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                if (!this.this$0.getIsMiniPlayerMode()) {
                    if (this.this$0.isInPipMode) {
                        return true;
                    }
                    this.this$0.toggleControls();
                    return true;
                }
                this.this$0.setMiniPlayerMode(false);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                if (this.this$0.getIsMiniPlayerMode() || this.this$0.isInPipMode) {
                    return false;
                }
                int iCoerceAtLeast = RangesKt.coerceAtLeast(rootView.getWidth(), 1);
                float x = e.getX();
                float f = iCoerceAtLeast;
                if (x < 0.4f * f) {
                    this.this$0.seekRelative(-10.0f);
                    return true;
                }
                if (x > f * 0.6f) {
                    this.this$0.seekRelative(10.0f);
                    return true;
                }
                this.this$0.togglePlayPause();
                return true;
            }
        });
        this.touchGestureDetector = gestureDetector;
        rootView.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda25
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return YouTubePlayerFragment.setupListeners$lambda$17(this.f$0, gestureDetector, view2, motionEvent);
            }
        });
        rootView.setFocusableInTouchMode(true);
        rootView.requestFocus();
        rootView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda26
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return YouTubePlayerFragment.setupListeners$lambda$18(this.f$0, view2, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$4(YouTubePlayerFragment youTubePlayerFragment, View view) {
        String str = youTubePlayerFragment.youtubeVideoId;
        if (str == null) {
            return;
        }
        if (youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
            youTubePlayerFragment.startIframePlayer(str, Float.valueOf(youTubePlayerFragment.currentPlaybackSeconds));
        } else {
            youTubePlayerFragment.startDirectEmbedPlayer(str, Float.valueOf(youTubePlayerFragment.currentPlaybackSeconds));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$5(YouTubePlayerFragment youTubePlayerFragment, View view) {
        youTubePlayerFragment.playPreviousInQueue();
        youTubePlayerFragment.resetControlsTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$6(YouTubePlayerFragment youTubePlayerFragment, View view) {
        youTubePlayerFragment.seekRelative(-10.0f);
        youTubePlayerFragment.resetControlsTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$7(YouTubePlayerFragment youTubePlayerFragment, View view) {
        youTubePlayerFragment.togglePlayPause();
        youTubePlayerFragment.resetControlsTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$8(YouTubePlayerFragment youTubePlayerFragment, View view) {
        youTubePlayerFragment.seekRelative(10.0f);
        youTubePlayerFragment.resetControlsTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$9(YouTubePlayerFragment youTubePlayerFragment, View view) {
        youTubePlayerFragment.playNextInQueue();
        youTubePlayerFragment.resetControlsTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$14(YouTubePlayerFragment youTubePlayerFragment, View view) {
        String str = youTubePlayerFragment.youtubeVideoId;
        if (str == null) {
            return;
        }
        if (youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
            youTubePlayerFragment.startIframePlayer(str, Float.valueOf(youTubePlayerFragment.currentPlaybackSeconds));
        } else {
            youTubePlayerFragment.startDirectEmbedPlayer(str, Float.valueOf(youTubePlayerFragment.currentPlaybackSeconds));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupListeners$lambda$17(YouTubePlayerFragment youTubePlayerFragment, GestureDetector gestureDetector, View view, MotionEvent motionEvent) {
        if (youTubePlayerFragment.isMiniPlayerMode || youTubePlayerFragment.isInPipMode || youTubePlayerFragment.isYouTubeAdPlaying) {
            return false;
        }
        gestureDetector.onTouchEvent(motionEvent);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupListeners$lambda$18(YouTubePlayerFragment youTubePlayerFragment, View view, int i, KeyEvent keyEvent) {
        Intrinsics.checkNotNull(keyEvent);
        return youTubePlayerFragment.handleRemoteKeyEvent(keyEvent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closePlayer() {
        View viewFindViewById;
        saveCurrentPlaybackProgress(true);
        this.isMiniPlayerMode = false;
        FragmentActivity activity = getActivity();
        if (activity != null && (viewFindViewById = activity.findViewById(R.id.bottom_navigation)) != null) {
            viewFindViewById.setVisibility(0);
        }
        if (getParentFragmentManager().getBackStackEntryCount() > 0) {
            getParentFragmentManager().popBackStack();
        } else {
            getParentFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
        }
    }

    private final boolean canUseSystemPip() {
        FragmentActivity activity = getActivity();
        if (activity != null && Build.VERSION.SDK_INT >= 26) {
            return activity.getPackageManager().hasSystemFeature("android.software.picture_in_picture");
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handlePipOrMiniButtonClick() {
        Context context = getContext();
        if (context == null) {
            return;
        }
        FragmentActivity activity = getActivity();
        final MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        if (canUseSystemPip() && !MainActivity.INSTANCE.isTvDevice(context)) {
            this.mainHandler.removeCallbacks(this.hideControlsRunnable);
            new MaterialAlertDialogBuilder(context).setTitle((CharSequence) "Küçük Pencere Modu").setItems((CharSequence[]) new String[]{"Küçük Pencere (Uygulama İçi)", "Sistem PiP (Diğer Uygulamaların Üstünde)"}, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda40
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    YouTubePlayerFragment.handlePipOrMiniButtonClick$lambda$0(this.f$0, mainActivity, dialogInterface, i);
                }
            }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda41
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    YouTubePlayerFragment.handlePipOrMiniButtonClick$lambda$1(this.f$0, dialogInterface);
                }
            }).show();
        } else if (canUseSystemPip()) {
            this.mainHandler.removeCallbacks(this.hideControlsRunnable);
            new MaterialAlertDialogBuilder(context).setTitle((CharSequence) "Küçük Pencere Modu").setItems((CharSequence[]) new String[]{"Uygulama İçi Küçük Pencere (Önerilen)", "Android TV Sistem PiP"}, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda42
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    YouTubePlayerFragment.handlePipOrMiniButtonClick$lambda$2(this.f$0, mainActivity, dialogInterface, i);
                }
            }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda43
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    YouTubePlayerFragment.handlePipOrMiniButtonClick$lambda$3(this.f$0, dialogInterface);
                }
            }).show();
        } else {
            setMiniPlayerMode(true);
            Unit unit = Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handlePipOrMiniButtonClick$lambda$0(YouTubePlayerFragment youTubePlayerFragment, MainActivity mainActivity, DialogInterface dialogInterface, int i) {
        if (i == 0) {
            youTubePlayerFragment.setMiniPlayerMode(true);
        } else {
            if (i != 1) {
                return;
            }
            youTubePlayerFragment.enterSystemPictureInPictureDirect(mainActivity);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handlePipOrMiniButtonClick$lambda$1(YouTubePlayerFragment youTubePlayerFragment, DialogInterface dialogInterface) {
        if (youTubePlayerFragment.isMiniPlayerMode || youTubePlayerFragment.isInPipMode) {
            return;
        }
        youTubePlayerFragment.resetControlsTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handlePipOrMiniButtonClick$lambda$2(YouTubePlayerFragment youTubePlayerFragment, MainActivity mainActivity, DialogInterface dialogInterface, int i) {
        if (i == 0) {
            youTubePlayerFragment.setMiniPlayerMode(true);
        } else {
            if (i != 1) {
                return;
            }
            youTubePlayerFragment.enterSystemPictureInPictureDirect(mainActivity);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handlePipOrMiniButtonClick$lambda$3(YouTubePlayerFragment youTubePlayerFragment, DialogInterface dialogInterface) {
        if (youTubePlayerFragment.isMiniPlayerMode || youTubePlayerFragment.isInPipMode) {
            return;
        }
        youTubePlayerFragment.resetControlsTimer();
    }

    private final void enterSystemPictureInPictureDirect(MainActivity act) {
        Object objM11376constructorimpl;
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        prepareForPictureInPicture$app_release();
        PictureInPictureParams pictureInPictureParamsBuildPictureInPictureParams$app_release = buildPictureInPictureParams$app_release();
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubePlayerFragment youTubePlayerFragment = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(act.enterPictureInPictureMode(pictureInPictureParamsBuildPictureInPictureParams$app_release)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "YouTube Sistem PiP başlatılamadı, mini oynatıcıya geçiliyor: " + thM11379exceptionOrNullimpl.getMessage());
            setMiniPlayerMode(true);
        }
    }

    public final void setMiniPlayerMode(boolean enable) {
        View viewFindViewById;
        View viewFindViewById2;
        if (this.rootContainer == null || this.isMiniPlayerMode == enable) {
            return;
        }
        this.isMiniPlayerMode = enable;
        float f = getResources().getDisplayMetrics().density;
        ImageButton imageButton = null;
        if (enable) {
            this.mainHandler.removeCallbacks(this.hideControlsRunnable);
            View view = this.layoutControls;
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                view = null;
            }
            view.setVisibility(8);
            LinearLayout linearLayout = this.layoutHud;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
                linearLayout = null;
            }
            linearLayout.setVisibility(8);
            LinearLayout linearLayout2 = this.layoutError;
            if (linearLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout2 = null;
            }
            linearLayout2.setVisibility(8);
            View view2 = this.layoutMiniControls;
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMiniControls");
                view2 = null;
            }
            view2.setVisibility(0);
            int iCoerceAtLeast = RangesKt.coerceAtLeast((int) (ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA * f), 200);
            int i = (int) (14 * f);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(RangesKt.coerceAtLeast((int) (248 * f), (iCoerceAtLeast * 16) / 9), iCoerceAtLeast, 8388693);
            layoutParams.setMargins(i, i, i, i);
            FrameLayout frameLayout = this.rootContainer;
            if (frameLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout = null;
            }
            frameLayout.setLayoutParams(layoutParams);
            FrameLayout frameLayout2 = this.rootContainer;
            if (frameLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout2 = null;
            }
            frameLayout2.setElevation(20 * f);
            FrameLayout frameLayout3 = this.rootContainer;
            if (frameLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout3 = null;
            }
            frameLayout3.setFocusable(false);
            FrameLayout frameLayout4 = this.rootContainer;
            if (frameLayout4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout4 = null;
            }
            frameLayout4.setFocusableInTouchMode(false);
            FrameLayout frameLayout5 = this.rootContainer;
            if (frameLayout5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout5 = null;
            }
            frameLayout5.clearFocus();
            resetNativeViewportScale();
            FragmentActivity activity = getActivity();
            if (activity != null && (viewFindViewById2 = activity.findViewById(R.id.bottom_navigation)) != null) {
                viewFindViewById2.setVisibility(0);
            }
            FragmentActivity activity2 = getActivity();
            MainActivity mainActivity = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
            if (mainActivity != null) {
                mainActivity.ensureTvFocus();
            }
            Toast.makeText(getContext(), "Mini oynatıcı aktif • Arkada gezinmeye devam edebilirsiniz", 0).show();
            return;
        }
        View view3 = this.layoutMiniControls;
        if (view3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutMiniControls");
            view3 = null;
        }
        view3.setVisibility(8);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
        FrameLayout frameLayout6 = this.rootContainer;
        if (frameLayout6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout6 = null;
        }
        frameLayout6.setLayoutParams(layoutParams2);
        FrameLayout frameLayout7 = this.rootContainer;
        if (frameLayout7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout7 = null;
        }
        frameLayout7.setElevation(0.0f);
        FrameLayout frameLayout8 = this.rootContainer;
        if (frameLayout8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout8 = null;
        }
        frameLayout8.setFocusable(true);
        FrameLayout frameLayout9 = this.rootContainer;
        if (frameLayout9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout9 = null;
        }
        frameLayout9.setFocusableInTouchMode(true);
        FragmentActivity activity3 = getActivity();
        if (activity3 != null && (viewFindViewById = activity3.findViewById(R.id.bottom_navigation)) != null) {
            viewFindViewById.setVisibility(8);
        }
        FrameLayout frameLayout10 = this.rootContainer;
        if (frameLayout10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
            frameLayout10 = null;
        }
        frameLayout10.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                YouTubePlayerFragment.setMiniPlayerMode$lambda$1(this.f$0);
            }
        });
        showControls();
        resetControlsTimer();
        ImageButton imageButton2 = this.btnPlayPause;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
        } else {
            imageButton = imageButton2;
        }
        imageButton.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setMiniPlayerMode$lambda$1(YouTubePlayerFragment youTubePlayerFragment) {
        if (youTubePlayerFragment.isAdded()) {
            youTubePlayerFragment.applyNativeViewportQuality();
        }
    }

    public final boolean shouldEnterPictureInPicture$app_release() {
        if (!isAdded() || getView() == null || this.isMiniPlayerMode) {
            return false;
        }
        LinearLayout linearLayout = this.layoutError;
        if (linearLayout != null) {
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout = null;
            }
            if (linearLayout.getVisibility() == 0) {
                return false;
            }
        }
        return this.playerState == PlayerConstants.PlayerState.PLAYING || this.playerState == PlayerConstants.PlayerState.BUFFERING;
    }

    public final void prepareForPictureInPicture$app_release() {
        this.mainHandler.removeCallbacks(this.hideControlsRunnable);
        View view = this.layoutControls;
        ProgressBar progressBar = null;
        if (view != null) {
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                view = null;
            }
            view.setVisibility(8);
        }
        View view2 = this.layoutMiniControls;
        if (view2 != null) {
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutMiniControls");
                view2 = null;
            }
            view2.setVisibility(8);
        }
        LinearLayout linearLayout = this.layoutHud;
        if (linearLayout != null) {
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
                linearLayout = null;
            }
            linearLayout.setVisibility(8);
        }
        ProgressBar progressBar2 = this.progressLoading;
        if (progressBar2 != null) {
            if (progressBar2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
            } else {
                progressBar = progressBar2;
            }
            progressBar.setVisibility(8);
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0030  */
    /* JADX WARN: Code duplicated, block: B:16:0x0034  */
    /* JADX WARN: Code duplicated, block: B:18:0x0039  */
    /* JADX WARN: Code duplicated, block: B:21:0x0043  */
    /* JADX WARN: Code duplicated, block: B:23:0x0047  */
    /* JADX WARN: Code duplicated, block: B:24:0x004b  */
    /* JADX WARN: Code duplicated, block: B:26:0x004f  */
    /* JADX WARN: Code duplicated, block: B:28:0x0053  */
    /* JADX WARN: Code duplicated, block: B:29:0x005a  */
    public final PictureInPictureParams buildPictureInPictureParams$app_release() {
        YouTubePlayerView youTubePlayerView;
        FrameLayout frameLayout;
        View view;
        YouTubePlayerView youTubePlayerView2;
        PictureInPictureParams.Builder aspectRatio = GunesTvApp$$ExternalSyntheticApiModelOutline0.m().setAspectRatio(new Rational(16, 9));
        WebView webView = this.fallbackWebView;
        View view2 = null;
        if (webView == null) {
            youTubePlayerView = this.youTubePlayerView;
            if (youTubePlayerView == null) {
                frameLayout = this.rootContainer;
                if (frameLayout == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                } else {
                    view2 = frameLayout;
                }
                view = view2;
            } else {
                if (youTubePlayerView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
                    youTubePlayerView = null;
                }
                if (youTubePlayerView.getVisibility() == 0) {
                    youTubePlayerView2 = this.youTubePlayerView;
                    if (youTubePlayerView2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
                    } else {
                        view2 = youTubePlayerView2;
                    }
                    view = view2;
                } else {
                    frameLayout = this.rootContainer;
                    if (frameLayout == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                    } else {
                        view2 = frameLayout;
                    }
                    view = view2;
                }
            }
        } else {
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            if (webView.getVisibility() == 0) {
                WebView webView2 = this.fallbackWebView;
                if (webView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                } else {
                    view2 = webView2;
                }
                view = view2;
            } else {
                youTubePlayerView = this.youTubePlayerView;
                if (youTubePlayerView == null) {
                    frameLayout = this.rootContainer;
                    if (frameLayout == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                    } else {
                        view2 = frameLayout;
                    }
                    view = view2;
                } else {
                    if (youTubePlayerView == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
                        youTubePlayerView = null;
                    }
                    if (youTubePlayerView.getVisibility() == 0) {
                        youTubePlayerView2 = this.youTubePlayerView;
                        if (youTubePlayerView2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
                        } else {
                            view2 = youTubePlayerView2;
                        }
                        view = view2;
                    } else {
                        frameLayout = this.rootContainer;
                        if (frameLayout == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                        } else {
                            view2 = frameLayout;
                        }
                        view = view2;
                    }
                }
            }
        }
        Rect rect = new Rect();
        if (view.getGlobalVisibleRect(rect) && rect.width() > 0 && rect.height() > 0) {
            aspectRatio.setSourceRectHint(rect);
        }
        if (Build.VERSION.SDK_INT >= 31) {
            aspectRatio.setSeamlessResizeEnabled(true);
        }
        Context context = getContext();
        if (context != null) {
            aspectRatio.setActions(buildPipRemoteActions(context));
        }
        PictureInPictureParams pictureInPictureParamsBuild = aspectRatio.build();
        Intrinsics.checkNotNullExpressionValue(pictureInPictureParamsBuild, "build(...)");
        return pictureInPictureParamsBuild;
    }

    private final List<RemoteAction> buildPipRemoteActions(Context ctx) {
        if (Build.VERSION.SDK_INT < 26) {
            return CollectionsKt.emptyList();
        }
        boolean z = this.playerState == PlayerConstants.PlayerState.PLAYING;
        RemoteAction[] remoteActionArr = new RemoteAction[3];
        remoteActionArr[0] = buildPipRemoteActions$makeAction(ctx, 201326592, 9101, 2, R.drawable.ic_seek_rewind, "10 sn Geri");
        remoteActionArr[1] = buildPipRemoteActions$makeAction(ctx, 201326592, 9102, 1, z ? R.drawable.ic_pause_24 : R.drawable.ic_play_arrow_24, z ? "Duraklat" : "Oynat");
        remoteActionArr[2] = buildPipRemoteActions$makeAction(ctx, 201326592, 9103, 3, R.drawable.ic_seek_forward, "10 sn İleri");
        return CollectionsKt.listOf((Object[]) remoteActionArr);
    }

    private static final RemoteAction buildPipRemoteActions$makeAction(Context context, int i, int i2, int i3, int i4, String str) {
        Intent intent = new Intent(ACTION_YT_PIP_CONTROL);
        intent.setPackage(context.getPackageName());
        intent.putExtra(EXTRA_PIP_CONTROL_TYPE, i3);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, i2, intent, i);
        GunesTvApp$$ExternalSyntheticApiModelOutline0.m$2();
        String str2 = str;
        return GunesTvApp$$ExternalSyntheticApiModelOutline0.m(Icon.createWithResource(context, i4), str2, str2, broadcast);
    }

    private final void refreshPipActionsIfInPip() {
        FragmentActivity activity = getActivity();
        if (activity != null && Build.VERSION.SDK_INT >= 26 && activity.isInPictureInPictureMode()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment = this;
                activity.setPictureInPictureParams(buildPictureInPictureParams$app_release());
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    public final void onHostPictureInPictureModeChanged$app_release(boolean inPip) {
        View viewFindViewById;
        this.isInPipMode = inPip;
        if (inPip) {
            resetNativeViewportScale();
            prepareForPictureInPicture$app_release();
            refreshPipActionsIfInPip();
        } else {
            if (this.isMiniPlayerMode) {
                return;
            }
            FragmentActivity activity = getActivity();
            if (activity != null && (viewFindViewById = activity.findViewById(R.id.bottom_navigation)) != null) {
                viewFindViewById.setVisibility(8);
            }
            FrameLayout frameLayout = this.rootContainer;
            if (frameLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout = null;
            }
            frameLayout.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda47
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.onHostPictureInPictureModeChanged$lambda$0(this.f$0);
                }
            });
            showControls();
            resetControlsTimer();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHostPictureInPictureModeChanged$lambda$0(YouTubePlayerFragment youTubePlayerFragment) {
        if (youTubePlayerFragment.isAdded()) {
            youTubePlayerFragment.applyNativeViewportQuality();
        }
    }

    private final void registerPipControlReceiver() {
        Context context;
        if (this.pipControlReceiverRegistered || (context = getContext()) == null) {
            return;
        }
        ContextCompat.registerReceiver(context, this.pipControlReceiver, new IntentFilter(ACTION_YT_PIP_CONTROL), 4);
        this.pipControlReceiverRegistered = true;
    }

    private final void unregisterPipControlReceiver() {
        Unit unit;
        if (this.pipControlReceiverRegistered) {
            try {
                Result.Companion companion = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment = this;
                Context context = getContext();
                if (context != null) {
                    context.unregisterReceiver(this.pipControlReceiver);
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            this.pipControlReceiverRegistered = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showQualitySelectionDialog() {
        final ArrayList arrayListEmptyList;
        Context context = getContext();
        if (context == null) {
            return;
        }
        this.mainHandler.removeCallbacks(this.hideControlsRunnable);
        if (!this.availableQualityCodes.isEmpty()) {
            List<QualityOption> list = this.qualityOptions;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                QualityOption qualityOption = (QualityOption) obj;
                if (Intrinsics.areEqual(qualityOption.getCode(), "auto") || this.availableQualityCodes.contains(qualityOption.getCode())) {
                    arrayList.add(obj);
                }
            }
            arrayListEmptyList = arrayList;
        } else {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        if (arrayListEmptyList.size() < 2) {
            arrayListEmptyList = this.qualityOptions;
        }
        Iterator<QualityOption> it = arrayListEmptyList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getCode(), this.selectedQualityCode)) {
                break;
            } else {
                i++;
            }
        }
        Integer numValueOf = Integer.valueOf(i);
        if (numValueOf.intValue() < 0) {
            numValueOf = null;
        }
        int iIntValue = numValueOf != null ? numValueOf.intValue() : 1;
        List<QualityOption> list2 = arrayListEmptyList;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        for (QualityOption qualityOption2 : list2) {
            arrayList2.add(qualityOption2.getTitle() + " • " + qualityOption2.getSubtitle());
        }
        new MaterialAlertDialogBuilder(context).setTitle((CharSequence) "🎬 Video Kalitesi Seçin").setSingleChoiceItems((CharSequence[]) arrayList2.toArray(new String[0]), iIntValue, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                YouTubePlayerFragment.showQualitySelectionDialog$lambda$4(arrayListEmptyList, this, dialogInterface, i2);
            }
        }).setNegativeButton((CharSequence) "Kapat", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                YouTubePlayerFragment.showQualitySelectionDialog$lambda$6(this.f$0, dialogInterface);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showQualitySelectionDialog$lambda$4(List list, YouTubePlayerFragment youTubePlayerFragment, DialogInterface dialogInterface, int i) {
        QualityOption qualityOption = (QualityOption) CollectionsKt.getOrNull(list, i);
        if (qualityOption == null) {
            return;
        }
        youTubePlayerFragment.applyVideoQuality(qualityOption.getCode(), qualityOption.getTitle());
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showQualitySelectionDialog$lambda$6(YouTubePlayerFragment youTubePlayerFragment, DialogInterface dialogInterface) {
        youTubePlayerFragment.resetControlsTimer();
        MaterialButton materialButton = youTubePlayerFragment.btnQuality;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
            materialButton = null;
        }
        materialButton.requestFocus();
    }

    private final void applyVideoQuality(String code, String title) {
        this.selectedQualityCode = code;
        Context context = getContext();
        if (context != null) {
            PlayerSettingsManager.INSTANCE.setYouTubeTrailerQuality(context, code);
        }
        MaterialButton materialButton = this.btnQuality;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
            materialButton = null;
        }
        materialButton.setText(title);
        showHudFeedback(R.drawable.ic_player_settings, "Kalite: " + title);
        enforceFluidVideoQuality(true);
    }

    private final void setupTvFocusIndicators() {
        ImageButton imageButton;
        ImageButton imageButton2;
        ImageButton imageButton3;
        ImageButton imageButton4;
        ImageButton imageButton5;
        ImageButton imageButton6;
        ImageButton imageButton7;
        final int i = (int) (3 * getResources().getDisplayMetrics().density);
        final int color = Color.parseColor("#FFD54F");
        ImageButton imageButton8 = this.btnBack;
        MaterialButton materialButton = null;
        if (imageButton8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBack");
            imageButton = null;
        } else {
            imageButton = imageButton8;
        }
        ImageButton imageButton9 = this.btnPip;
        if (imageButton9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPip");
            imageButton2 = null;
        } else {
            imageButton2 = imageButton9;
        }
        ImageButton imageButton10 = this.btnPrev;
        if (imageButton10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPrev");
            imageButton3 = null;
        } else {
            imageButton3 = imageButton10;
        }
        ImageButton imageButton11 = this.btnRewind;
        if (imageButton11 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRewind");
            imageButton4 = null;
        } else {
            imageButton4 = imageButton11;
        }
        ImageButton imageButton12 = this.btnPlayPause;
        if (imageButton12 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            imageButton5 = null;
        } else {
            imageButton5 = imageButton12;
        }
        ImageButton imageButton13 = this.btnForward;
        if (imageButton13 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnForward");
            imageButton6 = null;
        } else {
            imageButton6 = imageButton13;
        }
        ImageButton imageButton14 = this.btnNext;
        if (imageButton14 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnNext");
            imageButton7 = null;
        } else {
            imageButton7 = imageButton14;
        }
        Iterator it = CollectionsKt.listOf((Object[]) new ImageButton[]{imageButton, imageButton2, imageButton3, imageButton4, imageButton5, imageButton6, imageButton7}).iterator();
        while (it.hasNext()) {
            ((ImageButton) it.next()).setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda49
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    YouTubePlayerFragment.setupTvFocusIndicators$lambda$0(this.f$0, view, z);
                }
            });
        }
        MaterialButton[] materialButtonArr = new MaterialButton[6];
        MaterialButton materialButton2 = this.btnQuality;
        if (materialButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
            materialButton2 = null;
        }
        materialButtonArr[0] = materialButton2;
        MaterialButton materialButton3 = this.btnSwitchEngine;
        if (materialButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
            materialButton3 = null;
        }
        materialButtonArr[1] = materialButton3;
        MaterialButton materialButton4 = this.btnOpenInYoutube;
        if (materialButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnOpenInYoutube");
            materialButton4 = null;
        }
        materialButtonArr[2] = materialButton4;
        MaterialButton materialButton5 = this.btnErrorTryWeb;
        if (materialButton5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorTryWeb");
            materialButton5 = null;
        }
        materialButtonArr[3] = materialButton5;
        MaterialButton materialButton6 = this.btnErrorOpenYoutube;
        if (materialButton6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorOpenYoutube");
            materialButton6 = null;
        }
        materialButtonArr[4] = materialButton6;
        MaterialButton materialButton7 = this.btnErrorReturnBrowser;
        if (materialButton7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorReturnBrowser");
        } else {
            materialButton = materialButton7;
        }
        materialButtonArr[5] = materialButton;
        for (MaterialButton materialButton8 : CollectionsKt.listOf((Object[]) materialButtonArr)) {
            final ColorStateList strokeColor = materialButton8.getStrokeColor();
            final int strokeWidth = materialButton8.getStrokeWidth();
            materialButton8.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda3
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    YouTubePlayerFragment.setupTvFocusIndicators$lambda$1(color, i, this, strokeColor, strokeWidth, view, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvFocusIndicators$lambda$0(YouTubePlayerFragment youTubePlayerFragment, View view, boolean z) {
        float f;
        if (z) {
            ImageButton imageButton = youTubePlayerFragment.btnPlayPause;
            if (imageButton == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                imageButton = null;
            }
            f = Intrinsics.areEqual(view, imageButton) ? FOCUS_SCALE_PLAY_BTN : FOCUS_SCALE;
        } else {
            f = 1.0f;
        }
        view.animate().scaleX(f).scaleY(f).translationZ(z ? 12.0f : 0.0f).setDuration(150L).setInterpolator(new DecelerateInterpolator()).start();
        if (z) {
            youTubePlayerFragment.resetControlsTimer();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvFocusIndicators$lambda$1(int i, int i2, YouTubePlayerFragment youTubePlayerFragment, ColorStateList colorStateList, int i3, View view, boolean z) {
        MaterialButton materialButton = view instanceof MaterialButton ? (MaterialButton) view : null;
        if (materialButton == null) {
            return;
        }
        float f = z ? 1.08f : 1.0f;
        ((MaterialButton) view).animate().scaleX(f).scaleY(f).translationZ(z ? 10.0f : 0.0f).setDuration(150L).setInterpolator(new DecelerateInterpolator()).start();
        if (z) {
            materialButton.setStrokeColor(ColorStateList.valueOf(i));
            materialButton.setStrokeWidth(i2);
            youTubePlayerFragment.resetControlsTimer();
        } else {
            materialButton.setStrokeColor(colorStateList);
            materialButton.setStrokeWidth(i3);
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0069  */
    /* JADX WARN: Multi-variable type inference failed */
    public final boolean handleRemoteKeyEvent(KeyEvent event) {
        View view;
        Object[] objArr;
        Intrinsics.checkNotNullParameter(event, "event");
        boolean z = false;
        if (!isAdded() || getView() == null || isHidden() || (view = getView()) == null || view.getVisibility() != 0 || this.isMiniPlayerMode || this.isInPipMode) {
            return false;
        }
        int keyCode = event.getKeyCode();
        LinearLayout linearLayout = null;
        ImageButton imageButton = null;
        if (keyCode == 4 || keyCode == 111) {
            if (event.getAction() != 0 && event.getAction() == 1) {
                View view2 = this.layoutControls;
                if (view2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                    view2 = null;
                }
                if (view2.getVisibility() == 0) {
                    View view3 = this.layoutControls;
                    if (view3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                        view3 = null;
                    }
                    if (view3.getAlpha() > 0.1f) {
                        z = true;
                    }
                }
                LinearLayout linearLayout2 = this.layoutError;
                if (linearLayout2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                } else {
                    linearLayout = linearLayout2;
                }
                if (linearLayout.getVisibility() != 0 && z && this.playerState == PlayerConstants.PlayerState.PLAYING) {
                    hideControls();
                } else {
                    closePlayer();
                }
            }
            return true;
        }
        if (event.getAction() != 0) {
            return false;
        }
        View view4 = this.layoutControls;
        if (view4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
            view4 = null;
        }
        if (view4.getVisibility() != 0) {
            objArr = false;
        } else {
            View view5 = this.layoutControls;
            if (view5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                view5 = null;
            }
            if (view5.getAlpha() > 0.1f) {
                objArr = true;
            } else {
                objArr = false;
            }
        }
        LinearLayout linearLayout3 = this.layoutError;
        if (linearLayout3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutError");
            linearLayout3 = null;
        }
        if (linearLayout3.getVisibility() == 0) {
            return false;
        }
        if (objArr == false) {
            if (keyCode != 4) {
                if (keyCode != 66) {
                    if (keyCode == 85) {
                        togglePlayPause();
                        return true;
                    }
                    if (keyCode != 111) {
                        if (keyCode != 89) {
                            if (keyCode != 90) {
                                if (keyCode == 126) {
                                    resumePlayback();
                                    return true;
                                }
                                if (keyCode != 127) {
                                    switch (keyCode) {
                                        case 19:
                                        case 20:
                                            showControls();
                                            ImageButton imageButton2 = this.btnPlayPause;
                                            if (imageButton2 == null) {
                                                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                                            } else {
                                                imageButton = imageButton2;
                                            }
                                            imageButton.requestFocus();
                                            resetControlsTimer();
                                            return true;
                                        case 21:
                                            break;
                                        case 22:
                                            break;
                                        case 23:
                                            break;
                                        default:
                                            return false;
                                    }
                                } else {
                                    pausePlayback();
                                    return true;
                                }
                            }
                            seekRelative(10.0f);
                            return true;
                        }
                        seekRelative(-10.0f);
                        return true;
                    }
                }
                togglePlayPause();
                return true;
            }
            closePlayer();
            return true;
        }
        resetControlsTimer();
        if (keyCode != 4) {
            if (keyCode != 66) {
                if (keyCode == 85) {
                    togglePlayPause();
                    return true;
                }
                if (keyCode != 111) {
                    if (keyCode == 89) {
                        seekRelative(-10.0f);
                        return true;
                    }
                    if (keyCode == 90) {
                        seekRelative(10.0f);
                        return true;
                    }
                    if (keyCode == 126) {
                        resumePlayback();
                        return true;
                    }
                    if (keyCode == 127) {
                        pausePlayback();
                        return true;
                    }
                    switch (keyCode) {
                        case 19:
                        case 20:
                        case 21:
                        case 22:
                            return handleControlsDpadNavigation(keyCode);
                        case 23:
                            break;
                        default:
                            return false;
                    }
                }
            }
            FragmentActivity activity = getActivity();
            View currentFocus = activity != null ? activity.getCurrentFocus() : null;
            if (currentFocus != null && (((currentFocus instanceof ImageButton) || (currentFocus instanceof MaterialButton)) && !Intrinsics.areEqual(currentFocus, getView()))) {
                currentFocus.performClick();
                return true;
            }
            togglePlayPause();
            return true;
        }
        if (this.playerState == PlayerConstants.PlayerState.PLAYING) {
            hideControls();
            return true;
        }
        closePlayer();
        return true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Multi-variable type inference failed */
    private final boolean handleControlsDpadNavigation(int keyCode) {
        ImageButton currentFocus;
        FragmentActivity activity = getActivity();
        ImageButton imageButton = null;
        MaterialButton materialButton = null;
        ImageButton imageButton2 = null;
        ImageButton imageButton3 = null;
        MaterialButton materialButton2 = null;
        MaterialButton materialButton3 = null;
        ImageButton imageButton4 = null;
        ImageButton imageButton5 = null;
        ImageButton imageButton6 = null;
        ImageButton imageButton7 = null;
        MaterialButton materialButton4 = null;
        MaterialButton materialButton5 = null;
        ImageButton imageButton8 = null;
        MaterialButton materialButton6 = null;
        MaterialButton materialButton7 = null;
        ImageButton imageButton9 = null;
        ImageButton imageButton10 = null;
        SeekBar seekBar = null;
        ImageButton imageButton11 = null;
        ImageButton imageButton12 = null;
        ImageButton imageButton13 = null;
        SeekBar seekBar2 = null;
        MaterialButton materialButton8 = null;
        ImageButton imageButton14 = null;
        ImageButton imageButton15 = null;
        SeekBar seekBar3 = null;
        ImageButton imageButton16 = null;
        ImageButton imageButton17 = null;
        ImageButton imageButton18 = null;
        SeekBar seekBar4 = null;
        MaterialButton materialButton9 = null;
        ImageButton imageButton19 = null;
        SeekBar seekBar5 = null;
        MaterialButton materialButton10 = null;
        ImageButton imageButton20 = null;
        if (activity == null || (currentFocus = activity.getCurrentFocus()) == null) {
            ImageButton imageButton21 = this.btnPlayPause;
            if (imageButton21 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                imageButton21 = null;
            }
            currentFocus = imageButton21;
        }
        MaterialButton materialButton11 = this.btnSwitchEngine;
        if (materialButton11 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
            materialButton11 = null;
        }
        Object[] objArr = materialButton11.getVisibility() == 0;
        int id = currentFocus.getId();
        if (id == R.id.btn_youtube_pip) {
            switch (keyCode) {
                case 20:
                    ImageButton imageButton22 = this.btnPlayPause;
                    if (imageButton22 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                    } else {
                        imageButton3 = imageButton22;
                    }
                    imageButton3.requestFocus();
                    return true;
                case 21:
                    ImageButton imageButton23 = this.btnBack;
                    if (imageButton23 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBack");
                    } else {
                        imageButton2 = imageButton23;
                    }
                    imageButton2.requestFocus();
                    return true;
                case 22:
                    MaterialButton materialButton12 = this.btnQuality;
                    if (materialButton12 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
                    } else {
                        materialButton = materialButton12;
                    }
                    materialButton.requestFocus();
                    return true;
            }
        }
        if (id == R.id.btn_youtube_quality) {
            switch (keyCode) {
                case 20:
                    ImageButton imageButton24 = this.btnPlayPause;
                    if (imageButton24 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                    } else {
                        imageButton5 = imageButton24;
                    }
                    imageButton5.requestFocus();
                    return true;
                case 21:
                    ImageButton imageButton25 = this.btnPip;
                    if (imageButton25 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnPip");
                    } else {
                        imageButton4 = imageButton25;
                    }
                    imageButton4.requestFocus();
                    return true;
                case 22:
                    if (objArr != false) {
                        MaterialButton materialButton13 = this.btnSwitchEngine;
                        if (materialButton13 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
                        } else {
                            materialButton2 = materialButton13;
                        }
                        materialButton2.requestFocus();
                    } else {
                        MaterialButton materialButton14 = this.btnOpenInYoutube;
                        if (materialButton14 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnOpenInYoutube");
                        } else {
                            materialButton3 = materialButton14;
                        }
                        materialButton3.requestFocus();
                    }
                    return true;
            }
        }
        if (id == R.id.btnback_youtube) {
            if (keyCode == 20) {
                ImageButton imageButton26 = this.btnPlayPause;
                if (imageButton26 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                } else {
                    imageButton7 = imageButton26;
                }
                imageButton7.requestFocus();
                return true;
            }
            if (keyCode == 22) {
                ImageButton imageButton27 = this.btnPip;
                if (imageButton27 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnPip");
                } else {
                    imageButton6 = imageButton27;
                }
                imageButton6.requestFocus();
                return true;
            }
        } else {
            if (id == R.id.btn_switch_engine) {
                switch (keyCode) {
                    case 20:
                        ImageButton imageButton28 = this.btnPlayPause;
                        if (imageButton28 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                        } else {
                            imageButton8 = imageButton28;
                        }
                        imageButton8.requestFocus();
                        return true;
                    case 21:
                        MaterialButton materialButton15 = this.btnQuality;
                        if (materialButton15 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
                        } else {
                            materialButton5 = materialButton15;
                        }
                        materialButton5.requestFocus();
                        return true;
                    case 22:
                        MaterialButton materialButton16 = this.btnOpenInYoutube;
                        if (materialButton16 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnOpenInYoutube");
                        } else {
                            materialButton4 = materialButton16;
                        }
                        materialButton4.requestFocus();
                        return true;
                }
            }
            if (id == R.id.btn_open_in_youtube) {
                if (keyCode == 20) {
                    ImageButton imageButton29 = this.btnForward;
                    if (imageButton29 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnForward");
                    } else {
                        imageButton9 = imageButton29;
                    }
                    imageButton9.requestFocus();
                    return true;
                }
                if (keyCode == 21) {
                    if (objArr != false) {
                        MaterialButton materialButton17 = this.btnSwitchEngine;
                        if (materialButton17 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
                        } else {
                            materialButton6 = materialButton17;
                        }
                        materialButton6.requestFocus();
                    } else {
                        MaterialButton materialButton18 = this.btnQuality;
                        if (materialButton18 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
                        } else {
                            materialButton7 = materialButton18;
                        }
                        materialButton7.requestFocus();
                    }
                    return true;
                }
            } else if (id == R.id.btn_youtube_prev) {
                if (keyCode == 19) {
                    ImageButton imageButton30 = this.btnBack;
                    if (imageButton30 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnBack");
                    } else {
                        imageButton11 = imageButton30;
                    }
                    imageButton11.requestFocus();
                    return true;
                }
                if (keyCode == 20) {
                    SeekBar seekBar6 = this.seekBar;
                    if (seekBar6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("seekBar");
                    } else {
                        seekBar = seekBar6;
                    }
                    seekBar.requestFocus();
                    return true;
                }
                if (keyCode == 22) {
                    ImageButton imageButton31 = this.btnRewind;
                    if (imageButton31 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("btnRewind");
                    } else {
                        imageButton10 = imageButton31;
                    }
                    imageButton10.requestFocus();
                    return true;
                }
            } else {
                if (id == R.id.btn_youtube_play_pause) {
                    switch (keyCode) {
                        case 19:
                            MaterialButton materialButton19 = this.btnQuality;
                            if (materialButton19 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
                            } else {
                                materialButton8 = materialButton19;
                            }
                            materialButton8.requestFocus();
                            return true;
                        case 20:
                            SeekBar seekBar7 = this.seekBar;
                            if (seekBar7 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("seekBar");
                            } else {
                                seekBar2 = seekBar7;
                            }
                            seekBar2.requestFocus();
                            return true;
                        case 21:
                            ImageButton imageButton32 = this.btnRewind;
                            if (imageButton32 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnRewind");
                            } else {
                                imageButton13 = imageButton32;
                            }
                            imageButton13.requestFocus();
                            return true;
                        case 22:
                            ImageButton imageButton33 = this.btnForward;
                            if (imageButton33 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnForward");
                            } else {
                                imageButton12 = imageButton33;
                            }
                            imageButton12.requestFocus();
                            return true;
                    }
                }
                if (id == R.id.btn_youtube_rewind) {
                    switch (keyCode) {
                        case 19:
                            ImageButton imageButton34 = this.btnBack;
                            if (imageButton34 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnBack");
                            } else {
                                imageButton16 = imageButton34;
                            }
                            imageButton16.requestFocus();
                            return true;
                        case 20:
                            SeekBar seekBar8 = this.seekBar;
                            if (seekBar8 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("seekBar");
                            } else {
                                seekBar3 = seekBar8;
                            }
                            seekBar3.requestFocus();
                            return true;
                        case 21:
                            ImageButton imageButton35 = this.btnPrev;
                            if (imageButton35 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnPrev");
                                imageButton35 = null;
                            }
                            if (imageButton35.getVisibility() == 0) {
                                ImageButton imageButton36 = this.btnPrev;
                                if (imageButton36 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnPrev");
                                } else {
                                    imageButton15 = imageButton36;
                                }
                                imageButton15.requestFocus();
                                return true;
                            }
                            break;
                        case 22:
                            ImageButton imageButton37 = this.btnPlayPause;
                            if (imageButton37 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                            } else {
                                imageButton14 = imageButton37;
                            }
                            imageButton14.requestFocus();
                            return true;
                    }
                } else if (id == R.id.btn_youtube_forward) {
                    switch (keyCode) {
                        case 19:
                            MaterialButton materialButton20 = this.btnOpenInYoutube;
                            if (materialButton20 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnOpenInYoutube");
                            } else {
                                materialButton9 = materialButton20;
                            }
                            materialButton9.requestFocus();
                            return true;
                        case 20:
                            SeekBar seekBar9 = this.seekBar;
                            if (seekBar9 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("seekBar");
                            } else {
                                seekBar4 = seekBar9;
                            }
                            seekBar4.requestFocus();
                            return true;
                        case 21:
                            ImageButton imageButton38 = this.btnPlayPause;
                            if (imageButton38 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                            } else {
                                imageButton18 = imageButton38;
                            }
                            imageButton18.requestFocus();
                            return true;
                        case 22:
                            ImageButton imageButton39 = this.btnNext;
                            if (imageButton39 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("btnNext");
                                imageButton39 = null;
                            }
                            if (imageButton39.getVisibility() == 0) {
                                ImageButton imageButton40 = this.btnNext;
                                if (imageButton40 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnNext");
                                } else {
                                    imageButton17 = imageButton40;
                                }
                                imageButton17.requestFocus();
                                return true;
                            }
                        default:
                            return false;
                    }
                } else {
                    if (id == R.id.btn_youtube_next) {
                        switch (keyCode) {
                            case 19:
                                MaterialButton materialButton21 = this.btnOpenInYoutube;
                                if (materialButton21 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnOpenInYoutube");
                                } else {
                                    materialButton10 = materialButton21;
                                }
                                materialButton10.requestFocus();
                                return true;
                            case 20:
                                SeekBar seekBar10 = this.seekBar;
                                if (seekBar10 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("seekBar");
                                } else {
                                    seekBar5 = seekBar10;
                                }
                                seekBar5.requestFocus();
                                return true;
                            case 21:
                                ImageButton imageButton41 = this.btnForward;
                                if (imageButton41 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("btnForward");
                                } else {
                                    imageButton19 = imageButton41;
                                }
                                imageButton19.requestFocus();
                                return true;
                        }
                    }
                    if (id != R.id.seekbar_youtube) {
                        ImageButton imageButton42 = this.btnPlayPause;
                        if (imageButton42 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                        } else {
                            imageButton = imageButton42;
                        }
                        imageButton.requestFocus();
                        return true;
                    }
                    if (keyCode == 19) {
                        ImageButton imageButton43 = this.btnPlayPause;
                        if (imageButton43 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                        } else {
                            imageButton20 = imageButton43;
                        }
                        imageButton20.requestFocus();
                        return true;
                    }
                    if (keyCode == 21) {
                        seekRelative(-15.0f);
                        return true;
                    }
                    if (keyCode == 22) {
                        seekRelative(15.0f);
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showHudFeedback(int iconRes, String text) {
        Runnable runnable = this.hideHudRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        ImageView imageView = this.ivHudIcon;
        LinearLayout linearLayout = null;
        if (imageView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("ivHudIcon");
            imageView = null;
        }
        imageView.setImageResource(iconRes);
        TextView textView = this.tvHudText;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvHudText");
            textView = null;
        }
        textView.setText(text);
        LinearLayout linearLayout2 = this.layoutHud;
        if (linearLayout2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
            linearLayout2 = null;
        }
        linearLayout2.setAlpha(0.0f);
        LinearLayout linearLayout3 = this.layoutHud;
        if (linearLayout3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
            linearLayout3 = null;
        }
        linearLayout3.setScaleX(0.85f);
        LinearLayout linearLayout4 = this.layoutHud;
        if (linearLayout4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
            linearLayout4 = null;
        }
        linearLayout4.setScaleY(0.85f);
        LinearLayout linearLayout5 = this.layoutHud;
        if (linearLayout5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
            linearLayout5 = null;
        }
        linearLayout5.setVisibility(0);
        LinearLayout linearLayout6 = this.layoutHud;
        if (linearLayout6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
        } else {
            linearLayout = linearLayout6;
        }
        linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
        Runnable runnable2 = new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                YouTubePlayerFragment.showHudFeedback$lambda$1(this.f$0);
            }
        };
        this.hideHudRunnable = runnable2;
        this.mainHandler.postDelayed(runnable2, 1200L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHudFeedback$lambda$1(final YouTubePlayerFragment youTubePlayerFragment) {
        LinearLayout linearLayout = youTubePlayerFragment.layoutHud;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
            linearLayout = null;
        }
        linearLayout.animate().alpha(0.0f).scaleX(0.85f).scaleY(0.85f).setDuration(180L).withEndAction(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda44
            @Override // java.lang.Runnable
            public final void run() {
                YouTubePlayerFragment.showHudFeedback$lambda$1$0(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHudFeedback$lambda$1$0(YouTubePlayerFragment youTubePlayerFragment) {
        LinearLayout linearLayout = youTubePlayerFragment.layoutHud;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHud");
            linearLayout = null;
        }
        linearLayout.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0032, code lost:
    
        if (r3.equals("default") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x003c, code lost:
    
        if (r3.equals("highres") != false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0046, code lost:
    
        if (r3.equals("small") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0050, code lost:
    
        if (r3.equals("light") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0072, code lost:
    
        if (r3.equals("tiny") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0077, code lost:
    
        return com.pierfrancescosoffritti.androidyoutubeplayer.core.player.PlayerConstants.PlaybackQuality.SMALL;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x007e, code lost:
    
        if (r3.equals("auto") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0083, code lost:
    
        return com.pierfrancescosoffritti.androidyoutubeplayer.core.player.PlayerConstants.PlaybackQuality.DEFAULT;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x0096, code lost:
    
        if (r3.equals("hd2160") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x009f, code lost:
    
        if (r3.equals("hd1440") == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x00a4, code lost:
    
        return com.pierfrancescosoffritti.androidyoutubeplayer.core.player.PlayerConstants.PlaybackQuality.HIGH_RES;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final com.pierfrancescosoffritti.androidyoutubeplayer.core.player.PlayerConstants.PlaybackQuality parsePlaybackQuality(java.lang.String r3) {
        /*
            Method dump skipped, instruction units count: 230
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.YouTubePlayerFragment.parsePlaybackQuality(java.lang.String):com.pierfrancescosoffritti.androidyoutubeplayer.core.player.PlayerConstants$PlaybackQuality");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateQualityButtonLabel(PlayerConstants.PlaybackQuality playbackQuality) {
        String str;
        String str2;
        if (this.btnQuality == null) {
            return;
        }
        String liveQualityLabel = formatLiveQualityLabel(playbackQuality);
        MaterialButton materialButton = null;
        if (Intrinsics.areEqual(this.selectedQualityCode, "auto")) {
            MaterialButton materialButton2 = this.btnQuality;
            if (materialButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
            } else {
                materialButton = materialButton2;
            }
            if (liveQualityLabel != null) {
                str2 = "Otomatik (" + liveQualityLabel + ")";
            } else {
                str2 = "Otomatik";
            }
            materialButton.setText(str2);
            return;
        }
        String qualityTitle = getQualityTitle(this.selectedQualityCode);
        PlayerConstants.PlaybackQuality playbackQualityQualityCodeToPlaybackQuality = qualityCodeToPlaybackQuality(this.selectedQualityCode);
        MaterialButton materialButton3 = this.btnQuality;
        if (materialButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnQuality");
        } else {
            materialButton = materialButton3;
        }
        if ((playbackQualityQualityCodeToPlaybackQuality == null || playbackQuality != playbackQualityQualityCodeToPlaybackQuality) && liveQualityLabel != null) {
            str = qualityTitle + " (" + liveQualityLabel + ")";
        } else {
            str = qualityTitle;
        }
        materialButton.setText(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handlePlayerStateTransition(PlayerConstants.PlayerState state, boolean isDirectEmbed) {
        this.playerState = state;
        int i = WhenMappings.$EnumSwitchMapping$0[state.ordinal()];
        ImageButton imageButton = null;
        ImageButton imageButton2 = null;
        ImageButton imageButton3 = null;
        ProgressBar progressBar = null;
        if (i == 1) {
            this.isReloadingQuality = false;
            cancelTimeout();
            ProgressBar progressBar2 = this.progressLoading;
            if (progressBar2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
                progressBar2 = null;
            }
            progressBar2.setVisibility(8);
            LinearLayout linearLayout = this.layoutError;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout = null;
            }
            linearLayout.setVisibility(8);
            MaterialButton materialButton = this.btnSwitchEngine;
            if (materialButton == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
                materialButton = null;
            }
            materialButton.setVisibility(0);
            MaterialButton materialButton2 = this.btnSwitchEngine;
            if (materialButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
                materialButton2 = null;
            }
            materialButton2.setText(isDirectEmbed ? "IFrame Modu" : "Web Modu");
            ImageButton imageButton4 = this.btnPlayPause;
            if (imageButton4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                imageButton4 = null;
            }
            imageButton4.setImageResource(R.drawable.ic_pause_24);
            ImageButton imageButton5 = this.btnMiniPlayPause;
            if (imageButton5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnMiniPlayPause");
            } else {
                imageButton = imageButton5;
            }
            imageButton.setImageResource(R.drawable.ic_pause_24);
            if (!this.isMiniPlayerMode && !this.isInPipMode) {
                scheduleAutoHideControls();
            }
            refreshPipActionsIfInPip();
            if (isDirectEmbed) {
                return;
            }
            applyActivePlayerQualityRange(this.selectedQualityCode, false);
            return;
        }
        if (i == 2) {
            if (!this.isInPipMode) {
                ProgressBar progressBar3 = this.progressLoading;
                if (progressBar3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
                } else {
                    progressBar = progressBar3;
                }
                progressBar.setVisibility(0);
            }
            if (isDirectEmbed) {
                return;
            }
            syncPlayerSizeAndQualityHint();
            return;
        }
        if (i == 3) {
            if (this.isReloadingQuality) {
                return;
            }
            ProgressBar progressBar4 = this.progressLoading;
            if (progressBar4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
                progressBar4 = null;
            }
            progressBar4.setVisibility(8);
            ImageButton imageButton6 = this.btnPlayPause;
            if (imageButton6 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                imageButton6 = null;
            }
            imageButton6.setImageResource(R.drawable.ic_play_arrow_24);
            ImageButton imageButton7 = this.btnMiniPlayPause;
            if (imageButton7 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnMiniPlayPause");
                imageButton7 = null;
            }
            imageButton7.setImageResource(R.drawable.ic_play_arrow_24);
            saveCurrentPlaybackProgress(true);
            refreshPipActionsIfInPip();
            if (this.isMiniPlayerMode || this.isInPipMode) {
                return;
            }
            showControls();
            ImageButton imageButton8 = this.btnPlayPause;
            if (imageButton8 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            } else {
                imageButton3 = imageButton8;
            }
            imageButton3.requestFocus();
            return;
        }
        if (i != 4) {
            return;
        }
        this.isReloadingQuality = false;
        ProgressBar progressBar5 = this.progressLoading;
        if (progressBar5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
            progressBar5 = null;
        }
        progressBar5.setVisibility(8);
        ImageButton imageButton9 = this.btnPlayPause;
        if (imageButton9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            imageButton9 = null;
        }
        imageButton9.setImageResource(R.drawable.ic_play_arrow_24);
        ImageButton imageButton10 = this.btnMiniPlayPause;
        if (imageButton10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnMiniPlayPause");
            imageButton10 = null;
        }
        imageButton10.setImageResource(R.drawable.ic_play_arrow_24);
        saveCurrentPlaybackProgress(true);
        refreshPipActionsIfInPip();
        if (hasNextInQueue()) {
            this.mainHandler.postDelayed(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.handlePlayerStateTransition$lambda$0(this.f$0);
                }
            }, 800L);
            return;
        }
        if (this.isMiniPlayerMode || this.isInPipMode) {
            return;
        }
        showControls();
        ImageButton imageButton11 = this.btnPlayPause;
        if (imageButton11 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
        } else {
            imageButton2 = imageButton11;
        }
        imageButton2.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handlePlayerStateTransition$lambda$0(YouTubePlayerFragment youTubePlayerFragment) {
        if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.playerState == PlayerConstants.PlayerState.ENDED) {
            youTubePlayerFragment.playNextInQueue();
        }
    }

    private final String buildDirectEmbedUrl(String videoId, float startSec) {
        String str;
        if (startSec >= 5.0f) {
            str = "&start=" + ((int) startSec);
        } else {
            str = "";
        }
        return "https://www.youtube.com/embed/" + videoId + "?autoplay=1&playsinline=1&controls=0&rel=0&iv_load_policy=3&cc_load_policy=0&fs=0&disablekb=1&enablejsapi=1&origin=https%3A%2F%2Fcom.gunes.tv" + str;
    }

    static /* synthetic */ void startDirectEmbedPlayer$default(YouTubePlayerFragment youTubePlayerFragment, String str, Float f, int i, Object obj) {
        if ((i & 2) != 0) {
            f = null;
        }
        youTubePlayerFragment.startDirectEmbedPlayer(str, f);
    }

    private final void startDirectEmbedPlayer(String videoId, Float overrideStartSec) {
        float fFloatValue;
        Unit unit;
        if (isAdded()) {
            this.currentEngine = EngineMode.DIRECT_EMBED;
            cancelTimeout();
            Log.i(TAG, "Doğrudan Resmi Embed Player başlatılıyor: videoId=" + videoId + ", quality=" + this.selectedQualityCode);
            WebView webView = null;
            try {
                Result.Companion companion = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment = this;
                YouTubePlayer youTubePlayer = this.youTubePlayer;
                if (youTubePlayer != null) {
                    youTubePlayer.pause();
                }
                WebView webView2 = this.internalWebView;
                if (webView2 != null) {
                    webView2.onPause();
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            YouTubePlayerView youTubePlayerView = this.youTubePlayerView;
            if (youTubePlayerView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
                youTubePlayerView = null;
            }
            youTubePlayerView.setVisibility(8);
            WebView webView3 = this.fallbackWebView;
            if (webView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView3 = null;
            }
            webView3.setVisibility(0);
            try {
                Result.Companion companion3 = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment2 = this;
                WebView webView4 = this.fallbackWebView;
                if (webView4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                    webView4 = null;
                }
                webView4.onResume();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            LinearLayout linearLayout = this.layoutError;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout = null;
            }
            linearLayout.setVisibility(8);
            ProgressBar progressBar = this.progressLoading;
            if (progressBar == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
                progressBar = null;
            }
            progressBar.setVisibility(0);
            MaterialButton materialButton = this.btnSwitchEngine;
            if (materialButton == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
                materialButton = null;
            }
            materialButton.setVisibility(0);
            MaterialButton materialButton2 = this.btnSwitchEngine;
            if (materialButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
                materialButton2 = null;
            }
            materialButton2.setText("IFrame Modu");
            configureDirectEmbedWebView();
            applyNativeViewportQuality();
            this.isDirectEmbedReady = false;
            this.isYouTubeAdPlaying = false;
            this.availableQualityCodes = CollectionsKt.emptyList();
            this.lastLoggedDecodedDims = "";
            if (overrideStartSec != null) {
                fFloatValue = overrideStartSec.floatValue();
            } else {
                Context context = getContext();
                Float fValueOf = context != null ? Float.valueOf(YouTubeLibraryManager.INSTANCE.getResumePositionSec(context, videoId)) : null;
                fFloatValue = fValueOf != null ? fValueOf.floatValue() : 0.0f;
            }
            Map<String, String> mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, "https://com.gunes.tv/"), TuplesKt.to(HttpHeaders.ORIGIN, "https://com.gunes.tv"));
            WebView webView5 = this.fallbackWebView;
            if (webView5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            } else {
                webView = webView5;
            }
            webView.loadUrl(buildDirectEmbedUrl(videoId, fFloatValue), mapMapOf);
            schedulePlaybackStartTimeout(videoId, 18000L);
            if (overrideStartSec != null || fFloatValue < 5.0f) {
                return;
            }
            showHudFeedback(R.drawable.ic_play_arrow_24, "Kaldığı yerden: " + formatTimeSec(fFloatValue));
        }
    }

    private final void configureDirectEmbedWebView() {
        if (this.isDirectEmbedConfigured) {
            return;
        }
        this.isDirectEmbedConfigured = true;
        WebView webView = this.fallbackWebView;
        WebView webView2 = null;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView = null;
        }
        webView.setBackgroundColor(-16777216);
        WebView webView3 = this.fallbackWebView;
        if (webView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView3 = null;
        }
        webView3.setLayerType(0, null);
        WebView webView4 = this.fallbackWebView;
        if (webView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView4 = null;
        }
        webView4.setFocusable(false);
        WebView webView5 = this.fallbackWebView;
        if (webView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView5 = null;
        }
        webView5.setFocusableInTouchMode(false);
        WebView webView6 = this.fallbackWebView;
        if (webView6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView6 = null;
        }
        webView6.setClickable(false);
        WebView webView7 = this.fallbackWebView;
        if (webView7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView7 = null;
        }
        WebSettings settings = webView7.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setUseWideViewPort(true);
        settings.setLoadWithOverviewMode(true);
        settings.setMixedContentMode(0);
        settings.setCacheMode(-1);
        settings.setUserAgentString(DESKTOP_USER_AGENT);
        WebView webView8 = this.fallbackWebView;
        if (webView8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView8 = null;
        }
        webView8.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda10
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return YouTubePlayerFragment.configureDirectEmbedWebView$lambda$1(this.f$0, view, motionEvent);
            }
        });
        WebView webView9 = this.fallbackWebView;
        if (webView9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView9 = null;
        }
        webView9.addJavascriptInterface(new DirectEmbedBridge(), "GunesYouTubeBridge");
        WebView webView10 = this.fallbackWebView;
        if (webView10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView10 = null;
        }
        webView10.setWebChromeClient(new WebChromeClient() { // from class: com.gunes.tv.YouTubePlayerFragment.configureDirectEmbedWebView.3
            @Override // android.webkit.WebChromeClient
            public boolean onConsoleMessage(ConsoleMessage consoleMessage) {
                Log.d(YouTubePlayerFragment.TAG, "DirectEmbed Console: " + (consoleMessage != null ? consoleMessage.message() : null));
                return true;
            }

            @Override // android.webkit.WebChromeClient
            public Bitmap getDefaultVideoPoster() {
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
                Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
                bitmapCreateBitmap.eraseColor(-16777216);
                return bitmapCreateBitmap;
            }
        });
        WebView webView11 = this.fallbackWebView;
        if (webView11 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
        } else {
            webView2 = webView11;
        }
        webView2.setWebViewClient(new WebViewClient() { // from class: com.gunes.tv.YouTubePlayerFragment.configureDirectEmbedWebView.4
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                Uri url;
                String lowerCase;
                boolean z = false;
                if ((request != null && !request.isForMainFrame()) || request == null || (url = request.getUrl()) == null) {
                    return false;
                }
                String string = url.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                if (Intrinsics.areEqual(string, "about:blank")) {
                    return false;
                }
                String host = url.getHost();
                if (host != null) {
                    Locale US = Locale.US;
                    Intrinsics.checkNotNullExpressionValue(US, "US");
                    lowerCase = host.toLowerCase(US);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                } else {
                    lowerCase = null;
                }
                if (lowerCase == null) {
                    lowerCase = "";
                }
                String encodedPath = url.getEncodedPath();
                String str = encodedPath != null ? encodedPath : "";
                if ((Intrinsics.areEqual(lowerCase, "youtube.com") || StringsKt.endsWith$default(lowerCase, ".youtube.com", false, 2, (Object) null) || Intrinsics.areEqual(lowerCase, "youtube-nocookie.com") || StringsKt.endsWith$default(lowerCase, ".youtube-nocookie.com", false, 2, (Object) null)) && StringsKt.startsWith$default(str, "/embed/", false, 2, (Object) null)) {
                    z = true;
                }
                return !z;
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
                String str = url;
                if (str == null || StringsKt.isBlank(str) || Intrinsics.areEqual(url, "about:blank") || !YouTubePlayerFragment.this.isAdded() || YouTubePlayerFragment.this.currentEngine != EngineMode.DIRECT_EMBED) {
                    return;
                }
                YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
                String str2 = youTubePlayerFragment.selectedQualityCode;
                String str3 = YouTubePlayerFragment.this.youtubeVideoId;
                if (str3 == null) {
                    str3 = "";
                }
                youTubePlayerFragment.injectDirectEmbedBridge(str2, str3);
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
                CharSequence description;
                super.onReceivedError(view, request, error);
                if (request == null || !request.isForMainFrame()) {
                    return;
                }
                String string = (error == null || (description = error.getDescription()) == null) ? null : description.toString();
                if (string == null) {
                    string = "";
                }
                Log.w(YouTubePlayerFragment.TAG, "DirectEmbed ana sayfa hatası: " + string);
                if (!YouTubePlayerFragment.this.hasTriedIframeFallback && YouTubePlayerFragment.this.isAdded() && YouTubePlayerFragment.this.currentEngine == EngineMode.DIRECT_EMBED) {
                    YouTubePlayerFragment.this.hasTriedIframeFallback = true;
                    YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
                    String str = youTubePlayerFragment.youtubeVideoId;
                    if (str == null) {
                        return;
                    }
                    youTubePlayerFragment.startIframePlayer(str, Float.valueOf(YouTubePlayerFragment.this.currentPlaybackSeconds));
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean configureDirectEmbedWebView$lambda$1(YouTubePlayerFragment youTubePlayerFragment, View view, MotionEvent motionEvent) {
        if (youTubePlayerFragment.isMiniPlayerMode || youTubePlayerFragment.isInPipMode || youTubePlayerFragment.isYouTubeAdPlaying) {
            return false;
        }
        GestureDetector gestureDetector = youTubePlayerFragment.touchGestureDetector;
        if (gestureDetector == null) {
            return true;
        }
        gestureDetector.onTouchEvent(motionEvent);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void injectDirectEmbedBridge(String targetQuality, String videoId) {
        String string = StringsKt.trim((CharSequence) targetQuality).toString();
        Locale US = Locale.US;
        Intrinsics.checkNotNullExpressionValue(US, "US");
        String lowerCase = string.toLowerCase(US);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strTrimIndent = StringsKt.trimIndent("\n            (function() {\n                try {\n                    window.__gunesTargetQuality = '" + StringsKt.replace$default(lowerCase, "'", "", false, 4, (Object) null) + "';\n                    window.__gunesCurrentVideoId = '" + StringsKt.replace$default(StringsKt.trim((CharSequence) videoId).toString(), "'", "", false, 4, (Object) null) + "';\n                    window.__gunesAppliedQualityForVideo = '';\n                    window.__gunesLastAdPlaying = false;\n\n                    if (window.__gunesPollTimer) {\n                        clearInterval(window.__gunesPollTimer);\n                        window.__gunesPollTimer = null;\n                    }\n                    if (window.__gunesMetricsTimer) {\n                        clearInterval(window.__gunesMetricsTimer);\n                        window.__gunesMetricsTimer = null;\n                    }\n\n                    window.__gunesSetQuality = function(target) {\n                        try {\n                            var t = String(target || 'auto').toLowerCase();\n                            window.__gunesTargetQuality = t;\n                            var mp = document.getElementById('movie_player');\n                            if (!mp || typeof mp.setPlaybackQualityRange !== 'function') return 'no_mp';\n                            var avail = (typeof mp.getAvailableQualityLevels === 'function') ? (mp.getAvailableQualityLevels() || []) : [];\n                            if (avail.length > 0 && window.GunesYouTubeBridge) {\n                                window.GunesYouTubeBridge.onAvailableQualities(avail.join(','));\n                            }\n                            if (t === 'auto') {\n                                mp.setPlaybackQualityRange('auto', 'auto');\n                                var vAuto = document.querySelector('video');\n                                var dimsAuto = vAuto ? (vAuto.videoWidth + 'x' + vAuto.videoHeight) : '0x0';\n                                return 'set_auto|dims=' + dimsAuto + '|avail=' + avail.join(',');\n                            }\n                            var hierarchy = ['hd2160', 'hd1440', 'hd1080', 'hd720', 'large', 'medium', 'small', 'tiny'];\n                            var chosen = t;\n                            if (avail.length > 0 && avail.indexOf(t) === -1) {\n                                var idx = hierarchy.indexOf(t);\n                                var found = null;\n                                if (idx !== -1) {\n                                    for (var i = idx; i < hierarchy.length; i++) {\n                                        if (avail.indexOf(hierarchy[i]) !== -1) { found = hierarchy[i]; break; }\n                                    }\n                                    if (!found) {\n                                        for (var j = idx - 1; j >= 0; j--) {\n                                            if (avail.indexOf(hierarchy[j]) !== -1) { found = hierarchy[j]; break; }\n                                        }\n                                    }\n                                }\n                                if (found) chosen = found;\n                            }\n                            mp.setPlaybackQualityRange(chosen, chosen);\n                            var cur = (typeof mp.getPlaybackQuality === 'function') ? mp.getPlaybackQuality() : '';\n                            var lbl = (typeof mp.getPlaybackQualityLabel === 'function') ? mp.getPlaybackQualityLabel() : '';\n                            var v = document.querySelector('video');\n                            var dims = v ? (v.videoWidth + 'x' + v.videoHeight) : '0x0';\n                            return 'set:' + chosen + '|cur=' + cur + '|lbl=' + lbl + '|dims=' + dims + '|avail=' + avail.join(',');\n                        } catch(e) {\n                            return 'err:' + (e && e.message ? e.message : String(e));\n                        }\n                    };\n\n                    window.__gunesTryApplyInitialQuality = function() {\n                        try {\n                            if (!window.__gunesCurrentVideoId || window.__gunesAppliedQualityForVideo === window.__gunesCurrentVideoId) {\n                                return false;\n                            }\n                            var mp = document.getElementById('movie_player');\n                            if (!mp || typeof mp.setPlaybackQualityRange !== 'function') return false;\n                            var avail = (typeof mp.getAvailableQualityLevels === 'function') ? (mp.getAvailableQualityLevels() || []) : [];\n                            if (!avail || avail.length === 0) return false;\n                            window.__gunesAppliedQualityForVideo = window.__gunesCurrentVideoId;\n                            if (window.GunesYouTubeBridge) {\n                                window.GunesYouTubeBridge.onAvailableQualities(avail.join(','));\n                            }\n                            window.__gunesSetQuality(window.__gunesTargetQuality);\n                            return true;\n                        } catch(e) {\n                            return false;\n                        }\n                    };\n\n                    window.__gunesGetDiagnostics = function() {\n                        try {\n                            var mp = document.getElementById('movie_player');\n                            var v = document.querySelector('video');\n                            var q = (mp && typeof mp.getPlaybackQuality === 'function') ? mp.getPlaybackQuality() : 'n/a';\n                            var lbl = (mp && typeof mp.getPlaybackQualityLabel === 'function') ? mp.getPlaybackQualityLabel() : 'n/a';\n                            var avail = (mp && typeof mp.getAvailableQualityLevels === 'function') ? (mp.getAvailableQualityLevels() || []).join(',') : 'n/a';\n                            var st = (mp && typeof mp.getPlayerState === 'function') ? mp.getPlayerState() : -99;\n                            var dims = v ? (v.videoWidth + 'x' + v.videoHeight) : '0x0';\n                            return 'q=' + q + ' lbl=' + lbl + ' dims=' + dims + ' state=' + st +\n                                   ' css=' + window.innerWidth + 'x' + window.innerHeight +\n                                   ' dpr=' + window.devicePixelRatio + ' avail=[' + avail + ']';\n                        } catch(e) {\n                            return 'err:' + (e && e.message ? e.message : String(e));\n                        }\n                    };\n\n                    var attempts = 0;\n                    function bindMoviePlayer() {\n                        attempts++;\n                        var mp = document.getElementById('movie_player');\n                        if (!mp || typeof mp.setPlaybackQualityRange !== 'function' || typeof mp.addEventListener !== 'function') {\n                            if (attempts >= 60 && window.__gunesPollTimer) {\n                                clearInterval(window.__gunesPollTimer);\n                                window.__gunesPollTimer = null;\n                            }\n                            return;\n                        }\n                        if (window.__gunesPollTimer) {\n                            clearInterval(window.__gunesPollTimer);\n                            window.__gunesPollTimer = null;\n                        }\n                        if (!mp.__gunesHooked) {\n                            mp.__gunesHooked = true;\n                            window.__gunesSyncAdState = function(curMp) {\n                                try {\n                                    var isAd = (typeof curMp.getAdState === 'function') && curMp.getAdState() === 1;\n                                    if (isAd !== window.__gunesLastAdPlaying) {\n                                        window.__gunesLastAdPlaying = isAd;\n                                        if (window.GunesYouTubeBridge) {\n                                            window.GunesYouTubeBridge.onAdStateChange(isAd);\n                                        }\n                                    }\n                                } catch(e) {}\n                            };\n                            mp.addEventListener('onStateChange', function(s) {\n                                var st = Number(s);\n                                if (window.GunesYouTubeBridge) {\n                                    window.GunesYouTubeBridge.onStateChange(st);\n                                }\n                                if (window.__gunesSyncAdState) window.__gunesSyncAdState(mp);\n                                if (st === 1 || st === 3) {\n                                    window.__gunesTryApplyInitialQuality();\n                                } else if (st === 5 && typeof mp.playVideo === 'function') {\n                                    mp.playVideo();\n                                }\n                            });\n                            mp.addEventListener('onAdStateChange', function() {\n                                if (window.__gunesSyncAdState) window.__gunesSyncAdState(mp);\n                            });\n                            mp.addEventListener('onPlaybackQualityChange', function(q) {\n                                var lbl = (typeof mp.getPlaybackQualityLabel === 'function') ? (mp.getPlaybackQualityLabel() || '') : '';\n                                var v = document.querySelector('video');\n                                var vw = v ? (v.videoWidth || 0) : 0;\n                                var vh = v ? (v.videoHeight || 0) : 0;\n                                var avail = (typeof mp.getAvailableQualityLevels === 'function') ? (mp.getAvailableQualityLevels() || []).join(',') : '';\n                                if (window.GunesYouTubeBridge) {\n                                    window.GunesYouTubeBridge.onPlaybackQualityChange(String(q || ''), String(lbl), Number(vw), Number(vh), String(avail));\n                                }\n                                window.__gunesTryApplyInitialQuality();\n                            });\n                            mp.addEventListener('onError', function(e) {\n                                if (window.GunesYouTubeBridge) {\n                                    window.GunesYouTubeBridge.onError(Number(e));\n                                }\n                            });\n                        }\n\n                        if (window.__gunesMetricsTimer) {\n                            clearInterval(window.__gunesMetricsTimer);\n                        }\n                        window.__gunesMetricsTimer = setInterval(function() {\n                            try {\n                                var curMp = document.getElementById('movie_player');\n                                if (!curMp) return;\n                                var ct = (typeof curMp.getCurrentTime === 'function') ? curMp.getCurrentTime() : 0;\n                                var dur = (typeof curMp.getDuration === 'function') ? curMp.getDuration() : 0;\n                                var st = (typeof curMp.getPlayerState === 'function') ? curMp.getPlayerState() : -1;\n                                var cq = (typeof curMp.getPlaybackQuality === 'function') ? (curMp.getPlaybackQuality() || '') : '';\n                                var lbl = (typeof curMp.getPlaybackQualityLabel === 'function') ? (curMp.getPlaybackQualityLabel() || '') : '';\n                                var avail = (typeof curMp.getAvailableQualityLevels === 'function') ? (curMp.getAvailableQualityLevels() || []).join(',') : '';\n                                var v = document.querySelector('video');\n                                var vw = v ? (v.videoWidth || 0) : 0;\n                                var vh = v ? (v.videoHeight || 0) : 0;\n                                if (window.__gunesSyncAdState) window.__gunesSyncAdState(curMp);\n                                window.__gunesTryApplyInitialQuality();\n                                if (window.GunesYouTubeBridge) {\n                                    window.GunesYouTubeBridge.onPlaybackMetrics(\n                                        isFinite(ct) ? ct : 0,\n                                        isFinite(dur) ? dur : 0,\n                                        Number(st),\n                                        String(cq),\n                                        String(lbl),\n                                        Number(vw),\n                                        Number(vh),\n                                        String(avail)\n                                    );\n                                }\n                            } catch(e) {}\n                        }, 500);\n\n                        if (window.GunesYouTubeBridge) {\n                            window.GunesYouTubeBridge.onPlayerReady();\n                        }\n                        window.__gunesTryApplyInitialQuality();\n                        var initSt = (typeof mp.getPlayerState === 'function') ? mp.getPlayerState() : -1;\n                        if ((initSt === -1 || initSt === 5) && typeof mp.playVideo === 'function') {\n                            mp.playVideo();\n                        }\n                    }\n\n                    bindMoviePlayer();\n                    if (!window.__gunesPollTimer) {\n                        var mpNow = document.getElementById('movie_player');\n                        if (!mpNow || typeof mpNow.setPlaybackQualityRange !== 'function') {\n                            window.__gunesPollTimer = setInterval(bindMoviePlayer, 150);\n                        }\n                    }\n                } catch(e) {}\n            })();\n        ");
        WebView webView = this.fallbackWebView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView = null;
        }
        webView.evaluateJavascript(strTrimIndent, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: YouTubePlayerFragment.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u0006\n\u0002\b\u0004\b\u0082\u0004\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\b\u0010\b\u001a\u00020\u0005H\u0007J\u0010\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0007J\u0010\u0010\f\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000eH\u0007J0\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000eH\u0007JH\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00162\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000eH\u0007J\u0010\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u000bH\u0007¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/YouTubePlayerFragment$DirectEmbedBridge;", "", "<init>", "(Lcom/gunes/tv/YouTubePlayerFragment;)V", "onAdStateChange", "", "adPlaying", "", "onPlayerReady", "onStateChange", "stateCode", "", "onAvailableQualities", "availCsv", "", "onPlaybackQualityChange", "quality", Constants.ScionAnalytics.PARAM_LABEL, "videoWidth", "videoHeight", "onPlaybackMetrics", "currentTime", "", TypedValues.TransitionType.S_DURATION, "onError", "errorCode", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class DirectEmbedBridge {
        public DirectEmbedBridge() {
        }

        @JavascriptInterface
        public final void onAdStateChange(final boolean adPlaying) {
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onAdStateChange$lambda$0(youTubePlayerFragment, adPlaying);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onAdStateChange$lambda$0(YouTubePlayerFragment youTubePlayerFragment, boolean z) {
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                youTubePlayerFragment.isYouTubeAdPlaying = z;
                if (!z || youTubePlayerFragment.layoutControls == null) {
                    return;
                }
                youTubePlayerFragment.mainHandler.removeCallbacks(youTubePlayerFragment.hideControlsRunnable);
                View view = youTubePlayerFragment.layoutControls;
                if (view == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                    view = null;
                }
                view.setVisibility(8);
            }
        }

        @JavascriptInterface
        public final void onPlayerReady() {
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onPlayerReady$lambda$0(youTubePlayerFragment);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPlayerReady$lambda$0(YouTubePlayerFragment youTubePlayerFragment) {
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                youTubePlayerFragment.isDirectEmbedReady = true;
                youTubePlayerFragment.cancelTimeout();
                String str = youTubePlayerFragment.youtubeVideoId;
                if (str == null) {
                    str = "";
                }
                youTubePlayerFragment.schedulePlaybackStartTimeout(str, 15000L);
                Log.d(YouTubePlayerFragment.TAG, "DirectEmbed #movie_player hazır (targetQuality=" + youTubePlayerFragment.selectedQualityCode + ")");
            }
        }

        @JavascriptInterface
        public final void onStateChange(final int stateCode) {
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onStateChange$lambda$0(youTubePlayerFragment, stateCode);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onStateChange$lambda$0(YouTubePlayerFragment youTubePlayerFragment, int i) {
            PlayerConstants.PlayerState playerState;
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                if (i == -1) {
                    playerState = PlayerConstants.PlayerState.UNSTARTED;
                } else if (i == 0) {
                    playerState = PlayerConstants.PlayerState.ENDED;
                } else if (i == 1) {
                    playerState = PlayerConstants.PlayerState.PLAYING;
                } else if (i == 2) {
                    playerState = PlayerConstants.PlayerState.PAUSED;
                } else if (i == 3) {
                    playerState = PlayerConstants.PlayerState.BUFFERING;
                } else if (i == 5) {
                    playerState = PlayerConstants.PlayerState.VIDEO_CUED;
                } else {
                    playerState = PlayerConstants.PlayerState.UNKNOWN;
                }
                Log.d(YouTubePlayerFragment.TAG, "DirectEmbed Durumu: " + playerState + " (" + i + ")");
                youTubePlayerFragment.handlePlayerStateTransition(playerState, true);
            }
        }

        @JavascriptInterface
        public final void onAvailableQualities(final String availCsv) {
            Intrinsics.checkNotNullParameter(availCsv, "availCsv");
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onAvailableQualities$lambda$0(youTubePlayerFragment, availCsv);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onAvailableQualities$lambda$0(YouTubePlayerFragment youTubePlayerFragment, String str) {
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                List listSplit$default = StringsKt.split$default((CharSequence) str, new String[]{","}, false, 0, 6, (Object) null);
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
                Iterator it = listSplit$default.iterator();
                while (it.hasNext()) {
                    arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (((String) obj).length() > 0) {
                        arrayList2.add(obj);
                    }
                }
                ArrayList arrayList3 = arrayList2;
                if (arrayList3.isEmpty()) {
                    return;
                }
                youTubePlayerFragment.availableQualityCodes = arrayList3;
            }
        }

        @JavascriptInterface
        public final void onPlaybackQualityChange(final String quality, final String label, final int videoWidth, final int videoHeight, final String availCsv) {
            Intrinsics.checkNotNullParameter(quality, "quality");
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(availCsv, "availCsv");
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onPlaybackQualityChange$lambda$0(youTubePlayerFragment, availCsv, quality, label, videoWidth, videoHeight);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPlaybackQualityChange$lambda$0(YouTubePlayerFragment youTubePlayerFragment, String str, String str2, String str3, int i, int i2) {
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                String str4 = str;
                if (!StringsKt.isBlank(str4)) {
                    List listSplit$default = StringsKt.split$default((CharSequence) str4, new String[]{","}, false, 0, 6, (Object) null);
                    ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
                    Iterator it = listSplit$default.iterator();
                    while (it.hasNext()) {
                        arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
                    }
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : arrayList) {
                        if (((String) obj).length() > 0) {
                            arrayList2.add(obj);
                        }
                    }
                    ArrayList arrayList3 = arrayList2;
                    if (!arrayList3.isEmpty()) {
                        youTubePlayerFragment.availableQualityCodes = arrayList3;
                    }
                }
                PlayerConstants.PlaybackQuality playbackQuality = youTubePlayerFragment.parsePlaybackQuality(str2);
                youTubePlayerFragment.lastReportedQuality = playbackQuality;
                youTubePlayerFragment.cancelTimeout();
                Log.i(YouTubePlayerFragment.TAG, "DirectEmbed Gerçek Akış Kalitesi: " + str2 + " (" + str3 + ") dims=" + i + "x" + i2 + " (hedef=" + youTubePlayerFragment.selectedQualityCode + ") avail=[" + str + "]");
                youTubePlayerFragment.updateQualityButtonLabel(playbackQuality);
                if (i <= 0 || i2 <= 0) {
                    return;
                }
                String str5 = i + "x" + i2;
                if (Intrinsics.areEqual(str5, youTubePlayerFragment.lastLoggedDecodedDims)) {
                    return;
                }
                youTubePlayerFragment.lastLoggedDecodedDims = str5;
                Log.i(YouTubePlayerFragment.TAG, "🎬 DirectEmbed Gerçek Video Çözünürlüğü Değişti: " + str5 + " (q=" + str2 + ", lbl=" + str3 + ", hedef=" + youTubePlayerFragment.selectedQualityCode + ")");
            }
        }

        @JavascriptInterface
        public final void onPlaybackMetrics(final double currentTime, final double duration, int stateCode, final String quality, final String label, final int videoWidth, final int videoHeight, final String availCsv) {
            Intrinsics.checkNotNullParameter(quality, "quality");
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(availCsv, "availCsv");
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onPlaybackMetrics$lambda$0(youTubePlayerFragment, currentTime, duration, availCsv, videoWidth, videoHeight, quality, label);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPlaybackMetrics$lambda$0(YouTubePlayerFragment youTubePlayerFragment, double d, double d2, String str, int i, int i2, String str2, String str3) {
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                float f = (float) d;
                TextView textView = null;
                if (Math.abs(f) <= Float.MAX_VALUE && f >= 0.0f) {
                    youTubePlayerFragment.currentPlaybackSeconds = f;
                    View view = youTubePlayerFragment.layoutControls;
                    if (view == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                        view = null;
                    }
                    if (view.getVisibility() == 0) {
                        youTubePlayerFragment.syncProgressUi(f);
                    }
                    youTubePlayerFragment.saveCurrentPlaybackProgress(false);
                }
                float f2 = (float) d2;
                if (f2 > 0.0f && Math.abs(f2) <= Float.MAX_VALUE && Math.abs(f2 - youTubePlayerFragment.videoDurationSeconds) > 0.5f) {
                    youTubePlayerFragment.videoDurationSeconds = f2;
                    TextView textView2 = youTubePlayerFragment.tvDuration;
                    if (textView2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvDuration");
                    } else {
                        textView = textView2;
                    }
                    textView.setText(youTubePlayerFragment.formatTimeSec(f2));
                }
                if (youTubePlayerFragment.availableQualityCodes.isEmpty()) {
                    String str4 = str;
                    if (!StringsKt.isBlank(str4)) {
                        List listSplit$default = StringsKt.split$default((CharSequence) str4, new String[]{","}, false, 0, 6, (Object) null);
                        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
                        Iterator it = listSplit$default.iterator();
                        while (it.hasNext()) {
                            arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
                        }
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj : arrayList) {
                            if (((String) obj).length() > 0) {
                                arrayList2.add(obj);
                            }
                        }
                        ArrayList arrayList3 = arrayList2;
                        if (!arrayList3.isEmpty()) {
                            youTubePlayerFragment.availableQualityCodes = arrayList3;
                        }
                    }
                }
                if (i <= 0 || i2 <= 0) {
                    return;
                }
                String str5 = i + "x" + i2;
                if (Intrinsics.areEqual(str5, youTubePlayerFragment.lastLoggedDecodedDims)) {
                    return;
                }
                youTubePlayerFragment.lastLoggedDecodedDims = str5;
                Log.i(YouTubePlayerFragment.TAG, "🎬 DirectEmbed Gerçek Video Çözünürlüğü Değişti: " + str5 + " (q=" + str2 + ", lbl=" + str3 + ", hedef=" + youTubePlayerFragment.selectedQualityCode + ")");
            }
        }

        @JavascriptInterface
        public final void onError(final int errorCode) {
            Handler handler = YouTubePlayerFragment.this.mainHandler;
            final YouTubePlayerFragment youTubePlayerFragment = YouTubePlayerFragment.this;
            handler.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$DirectEmbedBridge$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubePlayerFragment.DirectEmbedBridge.onError$lambda$0(youTubePlayerFragment, errorCode);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Code duplicated, block: B:28:0x0070  */
        /* JADX WARN: Instruction removed from duplicated block: B:28:0x0070, please report this as an issue */
        public static final void onError$lambda$0(YouTubePlayerFragment youTubePlayerFragment, int i) {
            String str;
            if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                Log.w(YouTubePlayerFragment.TAG, "DirectEmbed Oynatıcı Hatası: " + i);
                youTubePlayerFragment.cancelTimeout();
                if ((i == 153 || i == 5) && !youTubePlayerFragment.hasTriedIframeFallback) {
                    youTubePlayerFragment.hasTriedIframeFallback = true;
                    String str2 = youTubePlayerFragment.youtubeVideoId;
                    if (str2 == null) {
                        return;
                    }
                    youTubePlayerFragment.startIframePlayer(str2, Float.valueOf(youTubePlayerFragment.currentPlaybackSeconds));
                    return;
                }
                if (i == 2) {
                    str = "Geçersiz video kimliği (Hata 2).";
                } else if (i == 150) {
                    str = "Video yayıncısı harici oynatmayı kısıtlamış (Hata " + i + "). YouTube uygulamasında izleyebilirsiniz.";
                } else if (i == 100) {
                    str = "Video bulunamadı veya kaldırılmış (Hata 100).";
                } else if (i == 101) {
                    str = "Video yayıncısı harici oynatmayı kısıtlamış (Hata " + i + "). YouTube uygulamasında izleyebilirsiniz.";
                } else {
                    str = "YouTube oynatıcı hatası (Kod: " + i + ").";
                }
                youTubePlayerFragment.showError(str);
            }
        }
    }

    static /* synthetic */ void startIframePlayer$default(YouTubePlayerFragment youTubePlayerFragment, String str, Float f, int i, Object obj) {
        if ((i & 2) != 0) {
            f = null;
        }
        youTubePlayerFragment.startIframePlayer(str, f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startIframePlayer(final String videoId, final Float overrideStartSec) {
        float fFloatValue;
        Unit unit;
        this.currentEngine = EngineMode.IFRAME;
        this.isYouTubeAdPlaying = false;
        cancelTimeout();
        YouTubePlayerView youTubePlayerView = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubePlayerFragment youTubePlayerFragment = this;
            WebView webView = this.fallbackWebView;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            webView.stopLoading();
            WebView webView2 = this.fallbackWebView;
            if (webView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView2 = null;
            }
            webView2.loadUrl("about:blank");
            WebView webView3 = this.fallbackWebView;
            if (webView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView3 = null;
            }
            webView3.onPause();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        WebView webView4 = this.fallbackWebView;
        if (webView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView4 = null;
        }
        webView4.setVisibility(8);
        YouTubePlayerView youTubePlayerView2 = this.youTubePlayerView;
        if (youTubePlayerView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            youTubePlayerView2 = null;
        }
        youTubePlayerView2.setVisibility(0);
        LinearLayout linearLayout = this.layoutError;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutError");
            linearLayout = null;
        }
        linearLayout.setVisibility(8);
        ProgressBar progressBar = this.progressLoading;
        if (progressBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
            progressBar = null;
        }
        progressBar.setVisibility(0);
        MaterialButton materialButton = this.btnSwitchEngine;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
            materialButton = null;
        }
        materialButton.setVisibility(0);
        MaterialButton materialButton2 = this.btnSwitchEngine;
        if (materialButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSwitchEngine");
            materialButton2 = null;
        }
        materialButton2.setText("Web Modu");
        applyNativeViewportQuality();
        if (this.isIframeInitialized && this.youTubePlayer != null) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment2 = this;
                WebView webView5 = this.internalWebView;
                if (webView5 != null) {
                    webView5.onResume();
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            if (overrideStartSec != null) {
                fFloatValue = overrideStartSec.floatValue();
            } else {
                Context context = getContext();
                Float fValueOf = context != null ? Float.valueOf(YouTubeLibraryManager.INSTANCE.getResumePositionSec(context, videoId)) : null;
                fFloatValue = fValueOf != null ? fValueOf.floatValue() : 0.0f;
            }
            YouTubePlayer youTubePlayer = this.youTubePlayer;
            if (youTubePlayer != null) {
                youTubePlayer.loadVideo(videoId, fFloatValue);
                return;
            }
            return;
        }
        Lifecycle lifecycle = getViewLifecycleOwner().getLifecycleRegistry();
        YouTubePlayerView youTubePlayerView3 = this.youTubePlayerView;
        if (youTubePlayerView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            youTubePlayerView3 = null;
        }
        lifecycle.addObserver(youTubePlayerView3);
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        IFramePlayerOptions iFramePlayerOptionsBuild = new IFramePlayerOptions.Builder(contextRequireContext).controls(0).fullscreen(1).autoplay(1).rel(0).build();
        optimizeInternalWebView();
        AbstractYouTubePlayerListener abstractYouTubePlayerListener = new AbstractYouTubePlayerListener() { // from class: com.gunes.tv.YouTubePlayerFragment$startIframePlayer$listener$1
            /* JADX WARN: Code duplicated, block: B:7:0x0015 A[PHI: r1
              0x0015: PHI (r1v11 java.lang.Float) = (r1v0 java.lang.Float), (r1v4 java.lang.Float) binds: [B:6:0x0013, B:12:0x002e] A[DONT_GENERATE, DONT_INLINE]] */
            @Override // com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener, com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.YouTubePlayerListener
            public void onReady(YouTubePlayer youTubePlayer2) {
                float fFloatValue2;
                Intrinsics.checkNotNullParameter(youTubePlayer2, "youTubePlayer");
                String str = this.this$0.youtubeVideoId;
                if (str == null) {
                    str = videoId;
                }
                Float fValueOf2 = overrideStartSec;
                if (fValueOf2 == null) {
                    Context context2 = this.this$0.getContext();
                    fValueOf2 = context2 != null ? Float.valueOf(YouTubeLibraryManager.INSTANCE.getResumePositionSec(context2, str)) : null;
                    if (fValueOf2 != null) {
                        fFloatValue2 = fValueOf2.floatValue();
                    } else {
                        fFloatValue2 = 0.0f;
                    }
                } else {
                    fFloatValue2 = fValueOf2.floatValue();
                }
                Log.d("YouTubePlayerFragment", "IFrame Player Hazır, video yükleniyor: targetId=" + str + " (resume=" + fFloatValue2 + ", quality=" + this.this$0.selectedQualityCode + ")");
                this.this$0.youTubePlayer = youTubePlayer2;
                this.this$0.isIframeInitialized = true;
                this.this$0.cancelTimeout();
                this.this$0.schedulePlaybackStartTimeout(str, 22000L);
                this.this$0.optimizeInternalWebView();
                this.this$0.applyNativeViewportQuality();
                WebView webView6 = this.this$0.internalWebView;
                if (webView6 != null) {
                    webView6.evaluateJavascript("window.__targetQuality = '" + this.this$0.selectedQualityCode + "';", null);
                }
                this.this$0.syncPlayerSizeAndQualityHint();
                this.this$0.logWebViewViewportDiagnostics("onReady");
                youTubePlayer2.loadVideo(str, fFloatValue2);
                if (overrideStartSec != null || fFloatValue2 < 5.0f) {
                    return;
                }
                this.this$0.showHudFeedback(R.drawable.ic_play_arrow_24, "Kaldığı yerden: " + this.this$0.formatTimeSec(fFloatValue2));
            }

            @Override // com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener, com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.YouTubePlayerListener
            public void onStateChange(YouTubePlayer youTubePlayer2, PlayerConstants.PlayerState state) {
                Intrinsics.checkNotNullParameter(youTubePlayer2, "youTubePlayer");
                Intrinsics.checkNotNullParameter(state, "state");
                Log.d("YouTubePlayerFragment", "IFrame Player Durumu: " + state);
                this.this$0.handlePlayerStateTransition(state, false);
            }

            @Override // com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener, com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.YouTubePlayerListener
            public void onPlaybackQualityChange(YouTubePlayer youTubePlayer2, PlayerConstants.PlaybackQuality playbackQuality) {
                Intrinsics.checkNotNullParameter(youTubePlayer2, "youTubePlayer");
                Intrinsics.checkNotNullParameter(playbackQuality, "playbackQuality");
                this.this$0.lastReportedQuality = playbackQuality;
                Log.i("YouTubePlayerFragment", "YouTube Player Gerçek Akış Kalitesi Bildirildi: " + playbackQuality + " (hedef=" + this.this$0.selectedQualityCode + ")");
                this.this$0.cancelTimeout();
                this.this$0.updateQualityButtonLabel(playbackQuality);
                this.this$0.logWebViewViewportDiagnostics("quality=" + playbackQuality);
            }

            @Override // com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener, com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.YouTubePlayerListener
            public void onVideoDuration(YouTubePlayer youTubePlayer2, float duration) {
                Intrinsics.checkNotNullParameter(youTubePlayer2, "youTubePlayer");
                if (duration <= 0.0f || Math.abs(duration) > Float.MAX_VALUE) {
                    return;
                }
                this.this$0.videoDurationSeconds = duration;
                TextView textView = this.this$0.tvDuration;
                if (textView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvDuration");
                    textView = null;
                }
                textView.setText(this.this$0.formatTimeSec(duration));
            }

            @Override // com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener, com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.YouTubePlayerListener
            public void onCurrentSecond(YouTubePlayer youTubePlayer2, float second) {
                Intrinsics.checkNotNullParameter(youTubePlayer2, "youTubePlayer");
                this.this$0.currentPlaybackSeconds = second;
                View view = this.this$0.layoutControls;
                if (view == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                    view = null;
                }
                if (view.getVisibility() == 0) {
                    this.this$0.syncProgressUi(second);
                }
                this.this$0.saveCurrentPlaybackProgress(false);
            }

            @Override // com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.AbstractYouTubePlayerListener, com.pierfrancescosoffritti.androidyoutubeplayer.core.player.listeners.YouTubePlayerListener
            public void onError(YouTubePlayer youTubePlayer2, PlayerConstants.PlayerError error) {
                String str;
                Intrinsics.checkNotNullParameter(youTubePlayer2, "youTubePlayer");
                Intrinsics.checkNotNullParameter(error, "error");
                this.this$0.isReloadingQuality = false;
                Log.w("YouTubePlayerFragment", "IFrame Player Hatası: " + error);
                this.this$0.cancelTimeout();
                if (error == PlayerConstants.PlayerError.VIDEO_NOT_PLAYABLE_IN_EMBEDDED_PLAYER) {
                    str = "Video yayıncısı harici gömülü oynatıcıyı kısıtlamış (Hata 150). YouTube uygulamasında izleyebilirsiniz.";
                } else {
                    str = "IFrame oynatıcı hatası (" + error + "). Web Modunu veya YouTube uygulamasını deneyebilirsiniz.";
                }
                this.this$0.showError(str);
            }
        };
        try {
            YouTubePlayerView youTubePlayerView4 = this.youTubePlayerView;
            if (youTubePlayerView4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            } else {
                youTubePlayerView = youTubePlayerView4;
            }
            youTubePlayerView.initialize(abstractYouTubePlayerListener, false, iFramePlayerOptionsBuild);
            schedulePlaybackStartTimeout(videoId, 15000L);
        } catch (Exception e) {
            Log.e(TAG, "youTubePlayerView initialize başarısız: " + e.getMessage());
            showError("IFrame oynatıcı başlatılamadı: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void schedulePlaybackStartTimeout(final String videoId, final long delayMs) {
        cancelTimeout();
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                YouTubePlayerFragment.schedulePlaybackStartTimeout$lambda$0(this.f$0, delayMs, videoId);
            }
        };
        this.initTimeoutRunnable = runnable;
        this.mainHandler.postDelayed(runnable, delayMs);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void schedulePlaybackStartTimeout$lambda$0(YouTubePlayerFragment youTubePlayerFragment, long j, String str) {
        if (youTubePlayerFragment.isAdded()) {
            LinearLayout linearLayout = youTubePlayerFragment.layoutError;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout = null;
            }
            if (linearLayout.getVisibility() == 0) {
                return;
            }
            if (youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
                if (youTubePlayerFragment.playerState == PlayerConstants.PlayerState.PLAYING || youTubePlayerFragment.hasTriedIframeFallback) {
                    return;
                }
                youTubePlayerFragment.hasTriedIframeFallback = true;
                Log.w(TAG, "DirectEmbed " + j + " ms içinde başlatılamadı. IFrame fallback devreye alınıyor...");
                String str2 = youTubePlayerFragment.youtubeVideoId;
                if (str2 != null) {
                    str = str2;
                }
                youTubePlayerFragment.startIframePlayer(str, Float.valueOf(youTubePlayerFragment.currentPlaybackSeconds));
                return;
            }
            if (youTubePlayerFragment.currentEngine != EngineMode.IFRAME || youTubePlayerFragment.playerState == PlayerConstants.PlayerState.PLAYING) {
                return;
            }
            Log.w(TAG, "IFrame " + j + " ms içinde başlatılamadı.");
            youTubePlayerFragment.showError("Oynatıcı zaman aşımına uğradı. Web Modunu deneyebilirsiniz.");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void optimizeInternalWebView() {
        YouTubePlayerView youTubePlayerView = this.youTubePlayerView;
        if (youTubePlayerView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            youTubePlayerView = null;
        }
        findAndConfigureWebView(youTubePlayerView);
    }

    private final void findAndConfigureWebView(ViewGroup group) {
        int childCount = group.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = group.getChildAt(i);
            if (childAt instanceof WebView) {
                WebView webView = (WebView) childAt;
                this.internalWebView = webView;
                configureHardwareAcceleration(webView);
                return;
            }
            if (childAt instanceof ViewGroup) {
                findAndConfigureWebView((ViewGroup) childAt);
            }
        }
    }

    private final String formatLiveQualityLabel(PlayerConstants.PlaybackQuality quality) {
        switch (WhenMappings.$EnumSwitchMapping$1[quality.ordinal()]) {
            case 1:
                return "4K / 1440p";
            case 2:
                return "1080p HD";
            case 3:
                return "720p HD";
            case 4:
                return "480p SD";
            case 5:
                return "360p";
            case 6:
                return "240p";
            default:
                return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void logWebViewViewportDiagnostics(final String tag) {
        WebView webView = this.internalWebView;
        if (webView == null) {
            return;
        }
        YouTubePlayerView youTubePlayerView = this.youTubePlayerView;
        YouTubePlayerView youTubePlayerView2 = null;
        if (youTubePlayerView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            youTubePlayerView = null;
        }
        final int width = youTubePlayerView.getWidth();
        YouTubePlayerView youTubePlayerView3 = this.youTubePlayerView;
        if (youTubePlayerView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
        } else {
            youTubePlayerView2 = youTubePlayerView3;
        }
        final int height = youTubePlayerView2.getHeight();
        final int width2 = webView.getWidth();
        final int height2 = webView.getHeight();
        webView.evaluateJavascript("(function(){\n    var ifr = document.querySelector('iframe');\n    var q = (typeof player !== 'undefined' && player.getPlaybackQuality) ? player.getPlaybackQuality() : 'n/a';\n    var avail = (typeof player !== 'undefined' && player.getAvailableQualityLevels) ? player.getAvailableQualityLevels().join(',') : 'n/a';\n    return 'css=' + window.innerWidth + 'x' + window.innerHeight +\n           ' dpr=' + window.devicePixelRatio +\n           ' ifr=' + (ifr ? (ifr.offsetWidth + 'x' + ifr.offsetHeight) : 'none') +\n           ' q=' + q + ' avail=[' + avail + ']';\n})();", new ValueCallback() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda46
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                YouTubePlayerFragment.logWebViewViewportDiagnostics$lambda$0(tag, width, height, width2, height2, (String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void logWebViewViewportDiagnostics$lambda$0(String str, int i, int i2, int i3, int i4, String str2) {
        Log.d(TAG, "📐 Diag[" + str + "] view=" + i + "x" + i2 + " wv=" + i3 + "x" + i4 + " js=" + str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void syncPlayerSizeAndQualityHint() {
        applyActivePlayerQualityRange(this.selectedQualityCode, false);
    }

    private final void configureHardwareAcceleration(WebView webView) {
        webView.setBackgroundColor(-16777216);
        webView.setLayerType(0, null);
        webView.setFocusable(false);
        webView.setFocusableInTouchMode(false);
        webView.setClickable(false);
        WebSettings settings = webView.getSettings();
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setCacheMode(-1);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setUseWideViewPort(true);
        settings.setLoadWithOverviewMode(true);
        settings.setUserAgentString(DESKTOP_USER_AGENT);
    }

    private final void resetNativeViewportScale() {
        YouTubePlayerView youTubePlayerView = this.youTubePlayerView;
        if (youTubePlayerView == null) {
            return;
        }
        ViewGroup[] viewGroupArr = new ViewGroup[2];
        WebView webView = null;
        if (youTubePlayerView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
            youTubePlayerView = null;
        }
        viewGroupArr[0] = youTubePlayerView;
        WebView webView2 = this.fallbackWebView;
        if (webView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
        } else {
            webView = webView2;
        }
        viewGroupArr[1] = webView;
        for (ViewGroup viewGroup : CollectionsKt.listOf((Object[]) viewGroupArr)) {
            ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
            if (layoutParams == null || layoutParams.width != -1 || layoutParams.height != -1) {
                viewGroup.setLayoutParams(new FrameLayout.LayoutParams(-1, -1, 17));
            }
            viewGroup.setScaleX(1.0f);
            viewGroup.setScaleY(1.0f);
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final PlayerConstants.PlaybackQuality qualityCodeToPlaybackQuality(String code) {
        switch (code.hashCode()) {
            case -1223675821:
                if (code.equals("hd1080")) {
                    return PlayerConstants.PlaybackQuality.HD1080;
                }
                return null;
            case -1078030475:
                if (code.equals("medium")) {
                    return PlayerConstants.PlaybackQuality.MEDIUM;
                }
                return null;
            case 99079737:
                if (code.equals(PlayerSettingsManager.DEF_YOUTUBE_TRAILER_QUALITY)) {
                    return PlayerConstants.PlaybackQuality.HD720;
                }
                return null;
            case 102742843:
                if (code.equals("large")) {
                    return PlayerConstants.PlaybackQuality.LARGE;
                }
                return null;
            case 109548807:
                if (code.equals("small")) {
                    return PlayerConstants.PlaybackQuality.SMALL;
                }
                return null;
            default:
                return null;
        }
    }

    private final WebView getActiveWebView() {
        if (this.currentEngine == EngineMode.DIRECT_EMBED) {
            WebView webView = this.fallbackWebView;
            if (webView == null) {
                return null;
            }
            if (webView != null) {
                return webView;
            }
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            return null;
        }
        if (this.internalWebView == null && this.youTubePlayerView != null) {
            optimizeInternalWebView();
        }
        return this.internalWebView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void applyNativeViewportQuality() {
        if (this.rootContainer == null || this.youTubePlayerView == null) {
            return;
        }
        resetNativeViewportScale();
        Log.d(TAG, "🎛️ Native HW viewport tam ekran (MATCH_PARENT 1920x1080, scale=1.00) sabitlendi");
    }

    static /* synthetic */ void applyActivePlayerQualityRange$default(YouTubePlayerFragment youTubePlayerFragment, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        youTubePlayerFragment.applyActivePlayerQualityRange(str, z);
    }

    private final void applyActivePlayerQualityRange(String qualityCode, final boolean flushBuffer) {
        WebView activeWebView = getActiveWebView();
        if (activeWebView == null) {
            return;
        }
        String string = StringsKt.trim((CharSequence) qualityCode).toString();
        Locale US = Locale.US;
        Intrinsics.checkNotNullExpressionValue(US, "US");
        final String lowerCase = string.toLowerCase(US);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (this.currentEngine == EngineMode.DIRECT_EMBED) {
            String str = "typeof window.__gunesSetQuality === 'function' ? window.__gunesSetQuality('" + StringsKt.replace$default(lowerCase, "'", "", false, 4, (Object) null) + "') : 'bridge_not_ready';";
            WebView webView = this.fallbackWebView;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            webView.evaluateJavascript(str, new ValueCallback() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda37
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    YouTubePlayerFragment.applyActivePlayerQualityRange$lambda$0(lowerCase, flushBuffer, (String) obj);
                }
            });
            if (flushBuffer) {
                Runnable runnable = this.qualityReloadRunnable;
                if (runnable != null) {
                    this.mainHandler.removeCallbacks(runnable);
                }
                Runnable runnable2 = new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda38
                    @Override // java.lang.Runnable
                    public final void run() {
                        YouTubePlayerFragment.applyActivePlayerQualityRange$lambda$2(this.f$0, lowerCase);
                    }
                };
                this.qualityReloadRunnable = runnable2;
                this.mainHandler.postDelayed(runnable2, 2500L);
                return;
            }
            return;
        }
        String str2 = this.youtubeVideoId;
        if (str2 == null) {
            str2 = "";
        }
        activeWebView.evaluateJavascript(StringsKt.trimIndent("\n            (function(){\n                try {\n                    if ('" + str2 + "') { window.__currentVideoId = '" + str2 + "'; }\n                    if (typeof setQuality === 'function') {\n                        return setQuality('" + lowerCase + "', " + flushBuffer + ");\n                    }\n                    return 'no_setQuality';\n                } catch(e) {\n                    return 'error:' + e.message;\n                }\n            })();\n        "), new ValueCallback() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda39
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                YouTubePlayerFragment.applyActivePlayerQualityRange$lambda$3(lowerCase, flushBuffer, (String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyActivePlayerQualityRange$lambda$0(String str, boolean z, String str2) {
        String strReplace$default;
        if (str2 == null || (strReplace$default = StringsKt.replace$default(str2, "\"", "", false, 4, (Object) null)) == null) {
            strReplace$default = "";
        }
        Log.d(TAG, "🎛️ applyActivePlayerQualityRange(" + str + ", flush=" + z + ") -> " + strReplace$default);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyActivePlayerQualityRange$lambda$2(YouTubePlayerFragment youTubePlayerFragment, final String str) {
        if (youTubePlayerFragment.isAdded() && youTubePlayerFragment.currentEngine == EngineMode.DIRECT_EMBED) {
            WebView webView = youTubePlayerFragment.fallbackWebView;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            webView.evaluateJavascript("typeof window.__gunesGetDiagnostics === 'function' ? window.__gunesGetDiagnostics() : 'no_diag';", new ValueCallback() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda36
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    YouTubePlayerFragment.applyActivePlayerQualityRange$lambda$2$0(str, (String) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyActivePlayerQualityRange$lambda$2$0(String str, String str2) {
        Log.i(TAG, "📐 PostSwitchDiag(" + str + "): " + (str2 != null ? StringsKt.replace$default(str2, "\"", "", false, 4, (Object) null) : null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyActivePlayerQualityRange$lambda$3(String str, boolean z, String str2) {
        String strReplace$default;
        if (str2 == null || (strReplace$default = StringsKt.replace$default(str2, "\"", "", false, 4, (Object) null)) == null) {
            strReplace$default = "";
        }
        Log.d(TAG, "🎛️ applyActivePlayerQualityRange(" + str + ", flush=" + z + ") -> " + strReplace$default);
    }

    static /* synthetic */ void enforceFluidVideoQuality$default(YouTubePlayerFragment youTubePlayerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        youTubePlayerFragment.enforceFluidVideoQuality(z);
    }

    private final void enforceFluidVideoQuality(boolean reloadStream) {
        applyNativeViewportQuality();
        applyActivePlayerQualityRange(this.selectedQualityCode, reloadStream);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void togglePlayPause() {
        resetControlsTimer();
        int i = WhenMappings.$EnumSwitchMapping$2[this.currentEngine.ordinal()];
        ImageButton imageButton = null;
        WebView webView = null;
        ImageButton imageButton2 = null;
        if (i != 1) {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            WebView webView2 = this.fallbackWebView;
            if (webView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            } else {
                webView = webView2;
            }
            webView.evaluateJavascript("(function() {\n    var mp = document.getElementById('movie_player');\n    var v = document.querySelector('video');\n    var st = (mp && typeof mp.getPlayerState === 'function') ? mp.getPlayerState() : -1;\n    var isPlaying = (st === 1) || (v && !v.paused);\n    if (isPlaying) {\n        if (mp && typeof mp.pauseVideo === 'function') mp.pauseVideo();\n        else if (v) v.pause();\n        return 'paused';\n    } else {\n        if (mp && typeof mp.playVideo === 'function') mp.playVideo();\n        else if (v) v.play();\n        return 'playing';\n    }\n})();", new ValueCallback() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda7
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    YouTubePlayerFragment.togglePlayPause$lambda$1(this.f$0, (String) obj);
                }
            });
            return;
        }
        YouTubePlayer youTubePlayer = this.youTubePlayer;
        if (youTubePlayer != null) {
            if (this.playerState == PlayerConstants.PlayerState.PLAYING) {
                youTubePlayer.pause();
                ImageButton imageButton3 = this.btnPlayPause;
                if (imageButton3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                    imageButton3 = null;
                }
                imageButton3.setImageResource(R.drawable.ic_play_arrow_24);
                showHudFeedback(R.drawable.ic_pause_24, "Duraklatıldı");
                showControls();
                ImageButton imageButton4 = this.btnPlayPause;
                if (imageButton4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
                } else {
                    imageButton2 = imageButton4;
                }
                imageButton2.requestFocus();
                return;
            }
            youTubePlayer.play();
            ImageButton imageButton5 = this.btnPlayPause;
            if (imageButton5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            } else {
                imageButton = imageButton5;
            }
            imageButton.setImageResource(R.drawable.ic_pause_24);
            showHudFeedback(R.drawable.ic_play_arrow_24, "Oynatılıyor");
            scheduleAutoHideControls();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void togglePlayPause$lambda$1(YouTubePlayerFragment youTubePlayerFragment, String str) {
        ImageButton imageButton = null;
        if (str != null && StringsKt.contains$default((CharSequence) str, (CharSequence) "playing", false, 2, (Object) null)) {
            ImageButton imageButton2 = youTubePlayerFragment.btnPlayPause;
            if (imageButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            } else {
                imageButton = imageButton2;
            }
            imageButton.setImageResource(R.drawable.ic_pause_24);
            youTubePlayerFragment.showHudFeedback(R.drawable.ic_play_arrow_24, "Oynatılıyor");
            youTubePlayerFragment.scheduleAutoHideControls();
            return;
        }
        ImageButton imageButton3 = youTubePlayerFragment.btnPlayPause;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            imageButton3 = null;
        }
        imageButton3.setImageResource(R.drawable.ic_play_arrow_24);
        youTubePlayerFragment.showHudFeedback(R.drawable.ic_pause_24, "Duraklatıldı");
        youTubePlayerFragment.showControls();
        ImageButton imageButton4 = youTubePlayerFragment.btnPlayPause;
        if (imageButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
        } else {
            imageButton = imageButton4;
        }
        imageButton.requestFocus();
    }

    private final void resumePlayback() {
        resetControlsTimer();
        ImageButton imageButton = this.btnPlayPause;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            imageButton = null;
        }
        imageButton.setImageResource(R.drawable.ic_pause_24);
        ImageButton imageButton2 = this.btnMiniPlayPause;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnMiniPlayPause");
            imageButton2 = null;
        }
        imageButton2.setImageResource(R.drawable.ic_pause_24);
        showHudFeedback(R.drawable.ic_play_arrow_24, "Oynatılıyor");
        int i = WhenMappings.$EnumSwitchMapping$2[this.currentEngine.ordinal()];
        if (i == 1) {
            YouTubePlayer youTubePlayer = this.youTubePlayer;
            if (youTubePlayer != null) {
                youTubePlayer.play();
            }
        } else {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            WebView webView = this.fallbackWebView;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            webView.evaluateJavascript("(function(){var mp=document.getElementById('movie_player');if(mp&&mp.playVideo)mp.playVideo();else{var v=document.querySelector('video');if(v)v.play();}})();", null);
        }
        scheduleAutoHideControls();
    }

    private final void pausePlayback() {
        resetControlsTimer();
        ImageButton imageButton = this.btnPlayPause;
        ImageButton imageButton2 = null;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
            imageButton = null;
        }
        imageButton.setImageResource(R.drawable.ic_play_arrow_24);
        ImageButton imageButton3 = this.btnMiniPlayPause;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnMiniPlayPause");
            imageButton3 = null;
        }
        imageButton3.setImageResource(R.drawable.ic_play_arrow_24);
        showHudFeedback(R.drawable.ic_pause_24, "Duraklatıldı");
        int i = WhenMappings.$EnumSwitchMapping$2[this.currentEngine.ordinal()];
        if (i == 1) {
            YouTubePlayer youTubePlayer = this.youTubePlayer;
            if (youTubePlayer != null) {
                youTubePlayer.pause();
            }
        } else {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            WebView webView = this.fallbackWebView;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            webView.evaluateJavascript("(function(){var mp=document.getElementById('movie_player');if(mp&&mp.pauseVideo)mp.pauseVideo();else{var v=document.querySelector('video');if(v)v.pause();}})();", null);
        }
        showControls();
        ImageButton imageButton4 = this.btnPlayPause;
        if (imageButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
        } else {
            imageButton2 = imageButton4;
        }
        imageButton2.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void seekToAbsolute(float targetSeconds) {
        float fCoerceAtLeast = RangesKt.coerceAtLeast(targetSeconds, 0.0f);
        float f = this.videoDurationSeconds;
        if (f > 1.0f) {
            fCoerceAtLeast = RangesKt.coerceAtMost(fCoerceAtLeast, f);
        }
        this.currentPlaybackSeconds = fCoerceAtLeast;
        TextView textView = this.tvCurrentTime;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvCurrentTime");
            textView = null;
        }
        textView.setText(formatTimeSec(fCoerceAtLeast));
        if (this.currentEngine == EngineMode.IFRAME) {
            YouTubePlayer youTubePlayer = this.youTubePlayer;
            if (youTubePlayer != null) {
                youTubePlayer.seekTo(fCoerceAtLeast);
                return;
            }
            return;
        }
        WebView webView = this.fallbackWebView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView = null;
        }
        webView.evaluateJavascript("(function(){var mp=document.getElementById('movie_player');if(mp&&mp.seekTo){mp.seekTo(" + fCoerceAtLeast + ",true);}else{var v=document.querySelector('video');if(v){v.currentTime=" + fCoerceAtLeast + ";}}})();", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void seekRelative(float deltaSeconds) {
        if (!this.isInPipMode && !this.isMiniPlayerMode) {
            resetControlsTimer();
            int i = (int) deltaSeconds;
            StringBuilder sb = deltaSeconds > 0.0f ? new StringBuilder("+") : new StringBuilder();
            sb.append(i);
            sb.append(" sn");
            showHudFeedback(deltaSeconds > 0.0f ? R.drawable.ic_seek_forward : R.drawable.ic_seek_rewind, sb.toString());
        }
        float fCoerceAtLeast = RangesKt.coerceAtLeast(this.currentPlaybackSeconds + deltaSeconds, 0.0f);
        float f = this.videoDurationSeconds;
        if (f > 1.0f) {
            fCoerceAtLeast = RangesKt.coerceAtMost(fCoerceAtLeast, f);
        }
        if (this.currentEngine == EngineMode.IFRAME) {
            YouTubePlayer youTubePlayer = this.youTubePlayer;
            if (youTubePlayer != null) {
                youTubePlayer.seekTo(fCoerceAtLeast);
                return;
            }
            return;
        }
        String strTrimIndent = StringsKt.trimIndent("\n                (function() {\n                    var mp = document.getElementById('movie_player');\n                    if (mp && typeof mp.seekTo === 'function') {\n                        var base = (typeof mp.getCurrentTime === 'function' && isFinite(mp.getCurrentTime())) ? mp.getCurrentTime() : " + this.currentPlaybackSeconds + ";\n                        mp.seekTo(Math.max(0, base + (" + deltaSeconds + ")), true);\n                    } else {\n                        var v = document.querySelector('video');\n                        if (v) {\n                            v.currentTime = Math.max(0, v.currentTime + (" + deltaSeconds + "));\n                        }\n                    }\n                })();\n            ");
        WebView webView = this.fallbackWebView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
            webView = null;
        }
        webView.evaluateJavascript(strTrimIndent, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void openExternalYouTubeApp() {
        String str = this.youtubeVideoId;
        if (str == null) {
            return;
        }
        YouTubeHelper youTubeHelper = YouTubeHelper.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (youTubeHelper.openInExternalApp(contextRequireContext, str)) {
            return;
        }
        showError("Video YouTube uygulamasında açılamadı.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showError(String message) {
        String str;
        ProgressBar progressBar = this.progressLoading;
        MaterialButton materialButton = null;
        if (progressBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("progressLoading");
            progressBar = null;
        }
        progressBar.setVisibility(8);
        LinearLayout linearLayout = this.layoutError;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutError");
            linearLayout = null;
        }
        linearLayout.setVisibility(0);
        TextView textView = this.tvErrorMessage;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvErrorMessage");
            textView = null;
        }
        textView.setText(message);
        MaterialButton materialButton2 = this.btnErrorTryWeb;
        if (materialButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorTryWeb");
            materialButton2 = null;
        }
        if (this.currentEngine == EngineMode.DIRECT_EMBED) {
        }
        materialButton2.setText(str);
        showControls();
        MaterialButton materialButton3 = this.btnErrorTryWeb;
        if (materialButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnErrorTryWeb");
        } else {
            materialButton = materialButton3;
        }
        materialButton.requestFocus();
    }

    private final void showControls() {
        this.lastDisplayedSecond = -1;
        syncProgressUi(this.currentPlaybackSeconds);
        View view = this.layoutControls;
        View view2 = null;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
            view = null;
        }
        view.setVisibility(0);
        View view3 = this.layoutControls;
        if (view3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
        } else {
            view2 = view3;
        }
        view2.animate().alpha(1.0f).setDuration(180L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void hideControls() {
        if (this.playerState == PlayerConstants.PlayerState.PLAYING) {
            LinearLayout linearLayout = this.layoutError;
            View view = null;
            if (linearLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutError");
                linearLayout = null;
            }
            if (linearLayout.getVisibility() != 0) {
                View view2 = this.layoutControls;
                if (view2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                } else {
                    view = view2;
                }
                view.animate().alpha(0.0f).setDuration(220L).withEndAction(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$$ExternalSyntheticLambda15
                    @Override // java.lang.Runnable
                    public final void run() {
                        YouTubePlayerFragment.hideControls$lambda$0(this.f$0);
                    }
                }).start();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideControls$lambda$0(YouTubePlayerFragment youTubePlayerFragment) {
        View view = youTubePlayerFragment.layoutControls;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
            view = null;
        }
        view.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleControls() {
        View view = this.layoutControls;
        ImageButton imageButton = null;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
            view = null;
        }
        if (view.getVisibility() == 0) {
            View view2 = this.layoutControls;
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutControls");
                view2 = null;
            }
            if (view2.getAlpha() > 0.5f) {
                hideControls();
                return;
            }
        }
        showControls();
        resetControlsTimer();
        ImageButton imageButton2 = this.btnPlayPause;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPlayPause");
        } else {
            imageButton = imageButton2;
        }
        imageButton.requestFocus();
    }

    private final void scheduleAutoHideControls() {
        this.mainHandler.removeCallbacks(this.hideControlsRunnable);
        this.mainHandler.postDelayed(this.hideControlsRunnable, AUTO_HIDE_CONTROLS_DELAY_MS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void resetControlsTimer() {
        showControls();
        scheduleAutoHideControls();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelTimeout() {
        Runnable runnable = this.initTimeoutRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        this.initTimeoutRunnable = null;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        if (this.currentEngine != EngineMode.DIRECT_EMBED || this.fallbackWebView == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubePlayerFragment youTubePlayerFragment = this;
            WebView webView = this.fallbackWebView;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                webView = null;
            }
            webView.onResume();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        saveCurrentPlaybackProgress(true);
        FragmentActivity activity = getActivity();
        if ((activity == null || !activity.isInPictureInPictureMode()) && this.currentEngine == EngineMode.DIRECT_EMBED && this.fallbackWebView != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment = this;
                WebView webView = this.fallbackWebView;
                WebView webView2 = null;
                if (webView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                    webView = null;
                }
                webView.evaluateJavascript("(function(){var mp=document.getElementById('movie_player');if(mp&&mp.pauseVideo)mp.pauseVideo();var v=document.querySelector('video');if(v)v.pause();})();", null);
                WebView webView3 = this.fallbackWebView;
                if (webView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                } else {
                    webView2 = webView3;
                }
                webView2.onPause();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        View viewFindViewById;
        FrameLayout frameLayout;
        super.onDestroyView();
        saveCurrentPlaybackProgress(true);
        unregisterPipControlReceiver();
        ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener = this.pendingInitLayoutListener;
        WebView webView = null;
        if (onGlobalLayoutListener != null && (frameLayout = this.rootContainer) != null) {
            if (frameLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout = null;
            }
            if (frameLayout.getViewTreeObserver().isAlive()) {
                FrameLayout frameLayout2 = this.rootContainer;
                if (frameLayout2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                    frameLayout2 = null;
                }
                frameLayout2.getViewTreeObserver().removeOnGlobalLayoutListener(onGlobalLayoutListener);
            }
        }
        this.pendingInitLayoutListener = null;
        cancelTimeout();
        Runnable runnable = this.qualityReloadRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        this.qualityReloadRunnable = null;
        this.mainHandler.removeCallbacks(this.hideControlsRunnable);
        Runnable runnable2 = this.hideHudRunnable;
        if (runnable2 != null) {
            this.mainHandler.removeCallbacks(runnable2);
        }
        FragmentActivity activity = getActivity();
        if (activity != null && (viewFindViewById = activity.findViewById(R.id.bottom_navigation)) != null) {
            viewFindViewById.setVisibility(0);
        }
        this.isMiniPlayerMode = false;
        this.isIframeInitialized = false;
        this.isDirectEmbedReady = false;
        this.isDirectEmbedConfigured = false;
        this.isYouTubeAdPlaying = false;
        this.youTubePlayer = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubePlayerFragment youTubePlayerFragment = this;
            WebView webView2 = this.fallbackWebView;
            if (webView2 != null) {
                if (webView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                    webView2 = null;
                }
                webView2.evaluateJavascript("(function(){if(window.__gunesPollTimer)clearInterval(window.__gunesPollTimer);if(window.__gunesMetricsTimer)clearInterval(window.__gunesMetricsTimer);})();", null);
                WebView webView3 = this.fallbackWebView;
                if (webView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                    webView3 = null;
                }
                webView3.removeJavascriptInterface("GunesYouTubeBridge");
                WebView webView4 = this.fallbackWebView;
                if (webView4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                    webView4 = null;
                }
                webView4.loadUrl("about:blank");
                WebView webView5 = this.fallbackWebView;
                if (webView5 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("fallbackWebView");
                } else {
                    webView = webView5;
                }
                webView.destroy();
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        if (this.youTubePlayerView != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                YouTubePlayerFragment youTubePlayerFragment = this;
                YouTubePlayerView youTubePlayerView = this.youTubePlayerView;
                if (youTubePlayerView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("youTubePlayerView");
                    youTubePlayerView = null;
                }
                youTubePlayerView.release();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }
}
