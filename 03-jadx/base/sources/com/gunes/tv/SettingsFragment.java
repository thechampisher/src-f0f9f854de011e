package com.gunes.tv;

import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Process;
import android.text.Editable;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.autofill.HintConstants;
import androidx.core.content.FileProvider;
import androidx.core.net.MailTo;
import androidx.core.view.GravityCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.window.core.layout.WindowSizeClass;
import com.airbnb.lottie.LottieAnimationView;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.material.switchmaterial.SwitchMaterial;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.LazyThreadSafetyMode;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: SettingsFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000ú\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0015*\u0002\u0098\u0001\b\u0007\u0018\u0000 º\u00012\u00020\u0001:\u0006¸\u0001¹\u0001º\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J&\u00100\u001a\u0004\u0018\u0001012\u0006\u00102\u001a\u0002032\b\u00104\u001a\u0004\u0018\u0001052\b\u00106\u001a\u0004\u0018\u000107H\u0016J\u001a\u00108\u001a\u0002092\u0006\u0010:\u001a\u0002012\b\u00106\u001a\u0004\u0018\u000107H\u0017J\b\u0010;\u001a\u000209H\u0002J\b\u0010<\u001a\u000209H\u0002J\b\u0010=\u001a\u000209H\u0002J\b\u0010>\u001a\u000209H\u0002J\b\u0010?\u001a\u000209H\u0002J\u0010\u0010@\u001a\u0002092\u0006\u0010A\u001a\u00020\u0010H\u0002J\b\u0010B\u001a\u000209H\u0002J\b\u0010C\u001a\u000209H\u0002J\b\u0010D\u001a\u000209H\u0002J\b\u0010E\u001a\u000209H\u0002J\b\u0010F\u001a\u000209H\u0002J\b\u0010G\u001a\u000209H\u0002J\"\u0010H\u001a\u0002092\f\u0010I\u001a\b\u0012\u0004\u0012\u00020(0'2\n\b\u0002\u0010J\u001a\u0004\u0018\u00010\u0010H\u0002J\b\u0010K\u001a\u000209H\u0002J\b\u0010L\u001a\u000209H\u0002J\u0010\u0010M\u001a\u00020\u00102\u0006\u0010N\u001a\u00020OH\u0002J\b\u0010P\u001a\u00020QH\u0002J\b\u0010R\u001a\u00020QH\u0002J\b\u0010S\u001a\u00020QH\u0002J\u0010\u0010T\u001a\u00020Q2\u0006\u0010U\u001a\u00020VH\u0002J\u0016\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u001d2\u0006\u0010U\u001a\u00020VH\u0002J\u0010\u0010Y\u001a\u00020Q2\u0006\u0010Z\u001a\u00020XH\u0002J6\u0010[\u001a\u0002092\u0006\u0010\\\u001a\u00020]2\f\u0010I\u001a\b\u0012\u0004\u0012\u00020(0'2\n\b\u0002\u0010^\u001a\u0004\u0018\u00010O2\n\b\u0002\u0010J\u001a\u0004\u0018\u00010\u0010H\u0002J\u0010\u0010_\u001a\u0002092\u0006\u0010N\u001a\u00020OH\u0002J&\u0010`\u001a\u0002092\u0006\u0010a\u001a\u00020Q2\u0014\u0010b\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0010\u0012\u0004\u0012\u0002090cH\u0002J\u000e\u0010d\u001a\u0002092\u0006\u0010\\\u001a\u00020]J\u0010\u0010e\u001a\u0002092\u0006\u0010\\\u001a\u00020]H\u0002J&\u0010f\u001a\u0002092\u0006\u0010\\\u001a\u00020]2\f\u0010I\u001a\b\u0012\u0004\u0012\u00020(0'2\u0006\u0010g\u001a\u00020QH\u0002J4\u0010h\u001a\u0002092\u0006\u0010\\\u001a\u00020]2\f\u0010I\u001a\b\u0012\u0004\u0012\u00020(0'2\b\b\u0002\u0010i\u001a\u00020j2\n\b\u0002\u0010J\u001a\u0004\u0018\u00010\u0010H\u0002J\u0010\u0010k\u001a\u00020\u00102\u0006\u0010l\u001a\u00020mH\u0002JH\u0010n\u001a\u0002092\u0006\u0010o\u001a\u00020\u00102\u0006\u0010p\u001a\u00020\u00102\u0006\u0010q\u001a\u00020\u00102\f\u0010r\u001a\b\u0012\u0004\u0012\u00020(0'2\u0018\u0010s\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020(0'\u0012\u0004\u0012\u0002090cH\u0002J\u001c\u0010t\u001a\b\u0012\u0004\u0012\u00020(0\u001d2\f\u0010I\u001a\b\u0012\u0004\u0012\u00020(0'H\u0002J\u0010\u0010u\u001a\u00020\u001a2\u0006\u0010v\u001a\u00020(H\u0002J\u0010\u0010w\u001a\u00020\u001a2\u0006\u0010v\u001a\u00020(H\u0002J\u0010\u0010x\u001a\u0002092\u0006\u0010y\u001a\u00020zH\u0002J\b\u0010{\u001a\u000209H\u0002J\u0010\u0010|\u001a\u0002092\u0006\u0010p\u001a\u00020\u0010H\u0002J\b\u0010}\u001a\u000209H\u0002J\u0011\u0010~\u001a\u0002092\u0007\u0010\u007f\u001a\u00030\u0080\u0001H\u0002J\t\u0010\u0081\u0001\u001a\u000209H\u0002J\u0013\u0010\u0082\u0001\u001a\u0002092\b\u0010\u0083\u0001\u001a\u00030\u0084\u0001H\u0002J)\u0010\u0085\u0001\u001a\u00030\u0086\u00012\b\u0010\u0087\u0001\u001a\u00030\u0088\u00012\u0013\u0010\u0089\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u001a\u0012\u0004\u0012\u0002090cH\u0002J\u0013\u0010\u008a\u0001\u001a\u00020\u001a2\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J\t\u0010\u008d\u0001\u001a\u000209H\u0002J\u001c\u0010\u008e\u0001\u001a\u0002092\u0007\u0010\u008f\u0001\u001a\u00020\u001a2\b\u0010\u0090\u0001\u001a\u00030\u0091\u0001H\u0002J\u0012\u0010\u0092\u0001\u001a\u0002092\u0007\u0010\u0093\u0001\u001a\u00020\u001aH\u0002J\u0018\u0010\u0094\u0001\u001a\u0002092\u0007\u0010\u0095\u0001\u001a\u00020QH\u0001¢\u0006\u0003\b\u0096\u0001J\u000f\u0010\u009a\u0001\u001a\u000209H\u0001¢\u0006\u0003\b\u009b\u0001J\t\u0010\u009c\u0001\u001a\u000209H\u0002J\t\u0010\u009d\u0001\u001a\u000209H\u0002J\t\u0010\u009e\u0001\u001a\u00020\u0010H\u0002J\t\u0010\u009f\u0001\u001a\u000209H\u0002J\u0016\u0010 \u0001\u001a\u0002092\u000b\b\u0002\u0010¡\u0001\u001a\u0004\u0018\u00010]H\u0002J&\u0010¢\u0001\u001a\u0002092\u0007\u0010£\u0001\u001a\u00020\u00102\u0007\u0010¤\u0001\u001a\u00020\u00102\t\u0010¡\u0001\u001a\u0004\u0018\u00010]H\u0002J\u0010\u0010¥\u0001\u001a\t\u0012\u0005\u0012\u00030¦\u00010\u001dH\u0002J0\u0010§\u0001\u001a\u0002092\b\u0010¨\u0001\u001a\u00030¦\u00012\u0007\u0010£\u0001\u001a\u00020\u00102\u0007\u0010¤\u0001\u001a\u00020\u00102\t\u0010¡\u0001\u001a\u0004\u0018\u00010]H\u0002J\t\u0010©\u0001\u001a\u00020\u0010H\u0002J\u0015\u0010ª\u0001\u001a\u0004\u0018\u00010]2\b\u0010\u0087\u0001\u001a\u00030\u0088\u0001H\u0002J\u0013\u0010«\u0001\u001a\u00020\u00102\b\u0010\u0087\u0001\u001a\u00030\u0088\u0001H\u0002J\t\u0010¬\u0001\u001a\u00020\u0010H\u0002J\u0018\u0010\u00ad\u0001\u001a\u00020\u00102\r\u0010®\u0001\u001a\b\u0012\u0004\u0012\u00020\u00100\u001dH\u0002J7\u0010¯\u0001\u001a\u0002092\t\u0010°\u0001\u001a\u0004\u0018\u00010\u00072\t\u0010±\u0001\u001a\u0004\u0018\u00010\u00072\t\u0010²\u0001\u001a\u0004\u0018\u00010\u00072\u000b\b\u0002\u0010³\u0001\u001a\u0004\u0018\u00010\u0007H\u0002J\t\u0010´\u0001\u001a\u000209H\u0002J\u0012\u0010µ\u0001\u001a\u0002092\u0007\u0010¶\u0001\u001a\u00020\u0010H\u0002J\t\u0010·\u0001\u001a\u000209H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0010X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082D¢\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00100\u001dX\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u001e\u001a\u00020\u001f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\"\u0010#\u001a\u0004\b \u0010!R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010&\u001a\b\u0012\u0004\u0012\u00020(0'X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010*\u001a\u0010\u0012\f\u0012\n ,*\u0004\u0018\u00010\u00100\u00100+X\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010-\u001a\u001c\u0012\u0018\u0012\u0016\u0012\u0004\u0012\u00020\u0010 ,*\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010.0.0+X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010/\u001a\u0010\u0012\f\u0012\n ,*\u0004\u0018\u00010\u00100\u00100+X\u0082\u0004¢\u0006\u0002\n\u0000R\u0013\u0010\u0097\u0001\u001a\u00030\u0098\u0001X\u0082\u0004¢\u0006\u0005\n\u0003\u0010\u0099\u0001¨\u0006»\u0001"}, d2 = {"Lcom/gunes/tv/SettingsFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "vpnSwitch", "Lcom/google/android/material/switchmaterial/SwitchMaterial;", "btnLanguageSelect", "Landroid/widget/Button;", "btnThemeSelect", "btnKeyboardSelect", "btnAdvancedColorCustomize", "btnHomeSectionsConfig", "btnBackupExport", "btnBackupImport", "btnWifiTransfer", "THEME_KEY", "", "PREFS_NAME", "TAG_VPN", "TAG_FEEDBACK", "USAGE_GUIDE_REMOTE_URL", "USAGE_GUIDE_FALLBACK_ASSET_URL", "FEEDBACK_EMAIL", "FEEDBACK_LOG_DIR", "FEEDBACK_LOG_FILE_NAME", "FEEDBACK_LOGCAT_LINE_COUNT", "", "FEEDBACK_LOG_CHAR_LIMIT", "FEEDBACK_SHARE_PACKAGES", "", "backupManager", "Lcom/gunes/tv/AppBackupManager;", "getBackupManager", "()Lcom/gunes/tv/AppBackupManager;", "backupManager$delegate", "Lkotlin/Lazy;", "backupProgressDialog", "Landroidx/appcompat/app/AlertDialog;", "pendingExportSections", "", "Lcom/gunes/tv/BackupSection;", "pendingExportPassword", "exportBackupLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "importBackupLauncher", "", "importBackupGetContentLauncher", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "showDnsTestWebView", "showSpeedTestDialog", "showUsageGuideWebView", "setupLanguageSelection", "showLanguageDialog", "updateLanguageButtonText", "languageTag", "setupThemeSelection", "setupKeyboardSelection", "showKeyboardTypeDialog", "updateKeyboardButtonText", "setupAdvancedColorCustomization", "setupBackupActions", "launchBackupExport", "sections", HintConstants.AUTOFILL_HINT_PASSWORD, "launchBackupImport", "showLocalBackupImportPicker", "buildLocalBackupListLabel", "file", "Ljava/io/File;", "supportsCreateDocumentPicker", "", "supportsOpenDocumentPicker", "supportsGetContentPicker", "canLaunchDocumentIntent", "intent", "Landroid/content/Intent;", "queryIntentActivitiesCompat", "Landroid/content/pm/ResolveInfo;", "isBrokenTvDocumentsStub", "resolveInfo", "exportBackup", "uri", "Landroid/net/Uri;", "localBackupFile", "shareBackupFile", "showBackupPasswordDialog", "isExport", "onPasswordEntered", "Lkotlin/Function1;", "startImportFromUri", "prepareBackupImport", "confirmBackupImport", "isPasswordProtected", "importBackup", "restoreMode", "Lcom/gunes/tv/RestoreMode;", "buildBackupPreviewMessage", "preview", "Lcom/gunes/tv/BackupPreviewResult;", "showBackupSectionPicker", TvContractCompat.ProgramColumns.COLUMN_TITLE, "message", "confirmLabel", "availableSections", "onConfirm", "sectionsInDisplayOrder", "getBackupSectionTitleRes", "section", "getBackupSectionDescriptionRes", "showImportCompletedDialog", "result", "Lcom/gunes/tv/BackupImportResult;", "restartApplication", "showBackupProgress", "hideBackupProgress", "showBackupError", "error", "", "showAdvancedColorCustomizationList", "showSingleColorEditor", "setting", "Lcom/gunes/tv/AppColorSetting;", "createPresetColorGrid", "Landroid/widget/GridLayout;", "context", "Landroid/content/Context;", "onColorPicked", "dp", "value", "", "showResetAllCustomColorsDialog", "showThemeDialog", "currentMode", "sharedPrefs", "Landroid/content/SharedPreferences;", "updateThemeButtonText", "mode", "updateVpnSwitchState", "isActivated", "updateVpnSwitchState$app_release", "vpnSwitchListener", "com/gunes/tv/SettingsFragment$vpnSwitchListener$1", "Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;", "setupVpnSwitch", "setupVpnSwitch$app_release", "showInstallDialog", "showVpnCompatibilityDialog", "getAppVersion", "sendEmailFeedback", "openFeedbackEmailComposer", "logAttachmentUri", "showFeedbackEmailAppPicker", "subject", "body", "getFeedbackTargetApps", "Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;", "launchFeedbackTargetApp", SearchKeyboardPreference.TYPE_APP, "buildFeedbackBody", "createFeedbackLogAttachmentUri", "buildFeedbackLogContents", "collectRecentLogcat", "runLogcatCommand", "command", "setupSubscriptionButton", "btnSubscribeRemoveAds", "btnSubscribeRemoveAdsYearly", "btnEarlyAccess", "btnSendEmailFeedback", "showEarlyAccessDialog", "openExternalUrl", ImagesContract.URL, "onDestroyView", "FeedbackTargetMode", "FeedbackTargetApp", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SettingsFragment extends Fragment {
    private static final String ARG_RESTORE_BACKUP_URI = "arg_restore_backup_uri";
    private AlertDialog backupProgressDialog;
    private Button btnAdvancedColorCustomize;
    private Button btnBackupExport;
    private Button btnBackupImport;
    private Button btnHomeSectionsConfig;
    private Button btnKeyboardSelect;
    private Button btnLanguageSelect;
    private Button btnThemeSelect;
    private Button btnWifiTransfer;
    private final ActivityResultLauncher<String> exportBackupLauncher;
    private final ActivityResultLauncher<String> importBackupGetContentLauncher;
    private final ActivityResultLauncher<String[]> importBackupLauncher;
    private String pendingExportPassword;
    private SwitchMaterial vpnSwitch;
    private final SettingsFragment$vpnSwitchListener$1 vpnSwitchListener;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private final String THEME_KEY = "theme_mode";
    private final String PREFS_NAME = "AppSettings";
    private final String TAG_VPN = "GunesTV_VPN";
    private final String TAG_FEEDBACK = "GunesTV_Feedback";
    private final String USAGE_GUIDE_REMOTE_URL = "https://oktay2617.github.io/gunes-tv-guide/";
    private final String USAGE_GUIDE_FALLBACK_ASSET_URL = "file:///android_asset/usage_guide_tr.html";
    private final String FEEDBACK_EMAIL = "oktay2617@gmail.com";
    private final String FEEDBACK_LOG_DIR = "feedback";
    private final String FEEDBACK_LOG_FILE_NAME = "feedback-log.txt";
    private final int FEEDBACK_LOGCAT_LINE_COUNT = WindowSizeClass.WIDTH_DP_LARGE_LOWER_BOUND;
    private final int FEEDBACK_LOG_CHAR_LIMIT = 180000;
    private final List<String> FEEDBACK_SHARE_PACKAGES = CollectionsKt.listOf((Object[]) new String[]{"com.whatsapp", "com.whatsapp.w4b", "org.telegram.messenger"});

    /* JADX INFO: renamed from: backupManager$delegate, reason: from kotlin metadata */
    private final Lazy backupManager = LazyKt.lazy(LazyThreadSafetyMode.NONE, new Function0() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda4
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return SettingsFragment.backupManager_delegate$lambda$0(this.f$0);
        }
    });
    private Set<? extends BackupSection> pendingExportSections = SetsKt.emptySet();

    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0082\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, d2 = {"Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;", "", "<init>", "(Ljava/lang/String;I)V", "EMAIL", "SHARE", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private enum FeedbackTargetMode {
        EMAIL,
        SHARE;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<FeedbackTargetMode> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[BackupSection.values().length];
            try {
                iArr[BackupSection.LIVE_TV_SOURCES.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[BackupSection.LIVE_TV_ACTIVITY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[BackupSection.VOD_DATA.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[BackupSection.LANGUAGE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[BackupSection.APPEARANCE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[BackupSection.SEARCH_HISTORY.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[BackupSection.SUBTITLE_SETTINGS.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr[BackupSection.PLAYER_SETTINGS.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr[BackupSection.BROWSER_DATA.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr[BackupSection.SECURITY_SETTINGS.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[FeedbackTargetMode.values().length];
            try {
                iArr2[FeedbackTargetMode.EMAIL.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                iArr2[FeedbackTargetMode.SHARE.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showUsageGuideWebView$lambda$4(DialogInterface dialogInterface, int i) {
    }

    /* JADX WARN: Type inference failed for: r0v26, types: [com.gunes.tv.SettingsFragment$vpnSwitchListener$1] */
    public SettingsFragment() {
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.CreateDocument("application/zip"), new ActivityResultCallback() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda5
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                SettingsFragment.exportBackupLauncher$lambda$0(this.f$0, (Uri) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.exportBackupLauncher = activityResultLauncherRegisterForActivityResult;
        ActivityResultLauncher<String[]> activityResultLauncherRegisterForActivityResult2 = registerForActivityResult(new ActivityResultContracts.OpenDocument(), new ActivityResultCallback() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda6
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                SettingsFragment.importBackupLauncher$lambda$0(this.f$0, (Uri) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult2, "registerForActivityResult(...)");
        this.importBackupLauncher = activityResultLauncherRegisterForActivityResult2;
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult3 = registerForActivityResult(new ActivityResultContracts.GetContent(), new ActivityResultCallback() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda7
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                SettingsFragment.importBackupGetContentLauncher$lambda$0(this.f$0, (Uri) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult3, "registerForActivityResult(...)");
        this.importBackupGetContentLauncher = activityResultLauncherRegisterForActivityResult3;
        this.vpnSwitchListener = new CompoundButton.OnCheckedChangeListener() { // from class: com.gunes.tv.SettingsFragment$vpnSwitchListener$1

            /* JADX INFO: compiled from: SettingsFragment.kt */
            @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
            public static final /* synthetic */ class WhenMappings {
                public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                static {
                    int[] iArr = new int[VpnControlAvailability.values().length];
                    try {
                        iArr[VpnControlAvailability.APP_MISSING.ordinal()] = 1;
                    } catch (NoSuchFieldError unused) {
                    }
                    try {
                        iArr[VpnControlAvailability.RECEIVER_MISSING.ordinal()] = 2;
                    } catch (NoSuchFieldError unused2) {
                    }
                    try {
                        iArr[VpnControlAvailability.READY.ordinal()] = 3;
                    } catch (NoSuchFieldError unused3) {
                    }
                    $EnumSwitchMapping$0 = iArr;
                }
            }

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                Intrinsics.checkNotNullParameter(buttonView, "buttonView");
                Context contextRequireContext = this.this$0.requireContext();
                Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
                if (isChecked) {
                    int i = WhenMappings.$EnumSwitchMapping$0[VpnHelperKt.getVpnControlAvailability(contextRequireContext).ordinal()];
                    if (i == 1) {
                        Log.w(this.this$0.TAG_VPN, "Uygulama yüklü değil, switch geri alınıyor.");
                        buttonView.setOnCheckedChangeListener(null);
                        buttonView.setChecked(false);
                        buttonView.setOnCheckedChangeListener(this);
                        VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, false);
                        this.this$0.showInstallDialog();
                        return;
                    }
                    if (i == 2) {
                        Log.w(this.this$0.TAG_VPN, "Kontrol receiver'ı erişilebilir değil, switch geri alınıyor.");
                        buttonView.setOnCheckedChangeListener(null);
                        buttonView.setChecked(false);
                        buttonView.setOnCheckedChangeListener(this);
                        VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, false);
                        this.this$0.showVpnCompatibilityDialog();
                        return;
                    }
                    if (i != 3) {
                        throw new NoWhenBranchMatchedException();
                    }
                }
                if (isChecked) {
                    Log.d(this.this$0.TAG_VPN, "VPN Başlatma komutu gönderiliyor...");
                    VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, true);
                    if (VpnConnectionManager.INSTANCE.bindVpn(contextRequireContext, true)) {
                        return;
                    }
                    VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, false);
                    buttonView.setOnCheckedChangeListener(null);
                    buttonView.setChecked(false);
                    buttonView.setOnCheckedChangeListener(this);
                    return;
                }
                Log.d(this.this$0.TAG_VPN, "VPN Durdurma komutu gönderiliyor...");
                VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, false);
                VpnConnectionManager.INSTANCE.unbindVpn(contextRequireContext, true);
            }
        };
    }

    public static final /* synthetic */ void access$shareBackupFile(SettingsFragment settingsFragment, File file) {
        settingsFragment.shareBackupFile(file);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0007HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;", "", Constants.ScionAnalytics.PARAM_LABEL, "", RemoteConfigConstants.RequestFieldKey.PACKAGE_NAME, "activityName", "mode", "Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;)V", "getLabel", "()Ljava/lang/String;", "getPackageName", "getActivityName", "getMode", "()Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class FeedbackTargetApp {
        private final String activityName;
        private final String label;
        private final FeedbackTargetMode mode;
        private final String packageName;

        public static /* synthetic */ FeedbackTargetApp copy$default(FeedbackTargetApp feedbackTargetApp, String str, String str2, String str3, FeedbackTargetMode feedbackTargetMode, int i, Object obj) {
            if ((i & 1) != 0) {
                str = feedbackTargetApp.label;
            }
            if ((i & 2) != 0) {
                str2 = feedbackTargetApp.packageName;
            }
            if ((i & 4) != 0) {
                str3 = feedbackTargetApp.activityName;
            }
            if ((i & 8) != 0) {
                feedbackTargetMode = feedbackTargetApp.mode;
            }
            return feedbackTargetApp.copy(str, str2, str3, feedbackTargetMode);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getPackageName() {
            return this.packageName;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getActivityName() {
            return this.activityName;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final FeedbackTargetMode getMode() {
            return this.mode;
        }

        public final FeedbackTargetApp copy(String label, String packageName, String activityName, FeedbackTargetMode mode) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(packageName, "packageName");
            Intrinsics.checkNotNullParameter(activityName, "activityName");
            Intrinsics.checkNotNullParameter(mode, "mode");
            return new FeedbackTargetApp(label, packageName, activityName, mode);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FeedbackTargetApp)) {
                return false;
            }
            FeedbackTargetApp feedbackTargetApp = (FeedbackTargetApp) other;
            return Intrinsics.areEqual(this.label, feedbackTargetApp.label) && Intrinsics.areEqual(this.packageName, feedbackTargetApp.packageName) && Intrinsics.areEqual(this.activityName, feedbackTargetApp.activityName) && this.mode == feedbackTargetApp.mode;
        }

        public int hashCode() {
            return (((((this.label.hashCode() * 31) + this.packageName.hashCode()) * 31) + this.activityName.hashCode()) * 31) + this.mode.hashCode();
        }

        public String toString() {
            return "FeedbackTargetApp(label=" + this.label + ", packageName=" + this.packageName + ", activityName=" + this.activityName + ", mode=" + this.mode + ")";
        }

        public FeedbackTargetApp(String label, String packageName, String activityName, FeedbackTargetMode mode) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(packageName, "packageName");
            Intrinsics.checkNotNullParameter(activityName, "activityName");
            Intrinsics.checkNotNullParameter(mode, "mode");
            this.label = label;
            this.packageName = packageName;
            this.activityName = activityName;
            this.mode = mode;
        }

        public final String getLabel() {
            return this.label;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        public final String getActivityName() {
            return this.activityName;
        }

        public final FeedbackTargetMode getMode() {
            return this.mode;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AppBackupManager backupManager_delegate$lambda$0(SettingsFragment settingsFragment) {
        Context contextRequireContext = settingsFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new AppBackupManager(contextRequireContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AppBackupManager getBackupManager() {
        return (AppBackupManager) this.backupManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void exportBackupLauncher$lambda$0(SettingsFragment settingsFragment, Uri uri) {
        Set<? extends BackupSection> set = settingsFragment.pendingExportSections;
        String str = settingsFragment.pendingExportPassword;
        settingsFragment.pendingExportSections = SetsKt.emptySet();
        settingsFragment.pendingExportPassword = null;
        if (uri == null || set.isEmpty()) {
            return;
        }
        exportBackup$default(settingsFragment, uri, set, null, str, 4, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void importBackupLauncher$lambda$0(SettingsFragment settingsFragment, Uri uri) {
        if (uri != null) {
            settingsFragment.prepareBackupImport(uri);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void importBackupGetContentLauncher$lambda$0(SettingsFragment settingsFragment, Uri uri) {
        if (uri != null) {
            settingsFragment.prepareBackupImport(uri);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        return inflater.inflate(R.layout.fragment_settings, container, false);
    }

    /* JADX WARN: Code duplicated, block: B:56:0x027a  */
    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        final Uri uri;
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        View viewFindViewById = view.findViewById(R.id.vpn_switch);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.vpnSwitch = (SwitchMaterial) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.btn_language_select);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.btnLanguageSelect = (Button) viewFindViewById2;
        View viewFindViewById3 = view.findViewById(R.id.btn_theme_select);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.btnThemeSelect = (Button) viewFindViewById3;
        View viewFindViewById4 = view.findViewById(R.id.btn_keyboard_select);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.btnKeyboardSelect = (Button) viewFindViewById4;
        View viewFindViewById5 = view.findViewById(R.id.btn_advanced_color_customize);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.btnAdvancedColorCustomize = (Button) viewFindViewById5;
        View viewFindViewById6 = view.findViewById(R.id.btn_home_sections_config);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        this.btnHomeSectionsConfig = (Button) viewFindViewById6;
        View viewFindViewById7 = view.findViewById(R.id.btn_backup_export);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
        this.btnBackupExport = (Button) viewFindViewById7;
        View viewFindViewById8 = view.findViewById(R.id.btn_backup_import);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById8, "findViewById(...)");
        this.btnBackupImport = (Button) viewFindViewById8;
        View viewFindViewById9 = view.findViewById(R.id.btn_wifi_transfer);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById9, "findViewById(...)");
        Button button = (Button) viewFindViewById9;
        this.btnWifiTransfer = button;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnWifiTransfer");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda56
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SettingsFragment.onViewCreated$lambda$0(this.f$0, view2);
            }
        });
        Button button2 = this.btnHomeSectionsConfig;
        if (button2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnHomeSectionsConfig");
            button2 = null;
        }
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda63
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SettingsFragment.onViewCreated$lambda$1(this.f$0, view2);
            }
        });
        Button button3 = (Button) view.findViewById(R.id.btn_dns_test);
        Button button4 = (Button) view.findViewById(R.id.btn_speed_test);
        Button button5 = (Button) view.findViewById(R.id.btn_support);
        Button button6 = (Button) view.findViewById(R.id.btn_subscribe_remove_ads);
        Button button7 = (Button) view.findViewById(R.id.btn_subscribe_remove_ads_yearly);
        Button button8 = (Button) view.findViewById(R.id.btn_early_access);
        Button button9 = (Button) view.findViewById(R.id.btn_send_email_feedback);
        Button button10 = (Button) view.findViewById(R.id.btn_usage_guide);
        TextView textView = (TextView) view.findViewById(R.id.tv_privacy_policy);
        TextView textView2 = (TextView) view.findViewById(R.id.tv_privacy_options);
        TextView textView3 = (TextView) view.findViewById(R.id.tv_app_version);
        LottieAnimationView lottieAnimationView = (LottieAnimationView) view.findViewById(R.id.supporter_crown_animation);
        TextView textView4 = (TextView) view.findViewById(R.id.tv_supporter_thanks);
        setupLanguageSelection();
        setupThemeSelection();
        setupKeyboardSelection();
        setupAdvancedColorCustomization();
        setupBackupActions();
        setupVpnSwitch$app_release();
        setupSubscriptionButton(button6, button7, button8, button9);
        textView3.setText(getString(R.string.settings_app_version_format, getAppVersion()));
        View viewFindViewById10 = view.findViewById(R.id.btn_quick_backup);
        if (viewFindViewById10 != null) {
            viewFindViewById10.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda64
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.onViewCreated$lambda$2(this.f$0, view2);
                }
            });
        }
        final ScrollView scrollView = (ScrollView) view.findViewById(R.id.settings_scroll_view);
        final View viewFindViewById11 = view.findViewById(R.id.header_cat_appearance);
        final View viewFindViewById12 = view.findViewById(R.id.header_cat_security);
        final View viewFindViewById13 = view.findViewById(R.id.header_cat_input);
        final View viewFindViewById14 = view.findViewById(R.id.header_cat_backup);
        final View viewFindViewById15 = view.findViewById(R.id.header_cat_about);
        View viewFindViewById16 = view.findViewById(R.id.chip_cat_appearance);
        if (viewFindViewById16 != null) {
            viewFindViewById16.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda66
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.onViewCreated$lambda$3(viewFindViewById11, scrollView, view2);
                }
            });
        }
        View viewFindViewById17 = view.findViewById(R.id.chip_cat_security);
        if (viewFindViewById17 != null) {
            viewFindViewById17.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda67
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.onViewCreated$lambda$4(viewFindViewById12, scrollView, view2);
                }
            });
        }
        View viewFindViewById18 = view.findViewById(R.id.chip_cat_input);
        if (viewFindViewById18 != null) {
            viewFindViewById18.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda68
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.onViewCreated$lambda$5(viewFindViewById13, scrollView, view2);
                }
            });
        }
        View viewFindViewById19 = view.findViewById(R.id.chip_cat_backup);
        if (viewFindViewById19 != null) {
            viewFindViewById19.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda69
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.onViewCreated$lambda$6(viewFindViewById14, scrollView, view2);
                }
            });
        }
        View viewFindViewById20 = view.findViewById(R.id.chip_cat_about);
        if (viewFindViewById20 != null) {
            viewFindViewById20.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda70
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.onViewCreated$lambda$7(viewFindViewById15, scrollView, view2);
                }
            });
        }
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda71
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.showDnsTestWebView();
            }
        });
        button4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda72
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.showSpeedTestDialog();
            }
        });
        button5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda57
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SettingsFragment.onViewCreated$lambda$10(this.f$0, view2);
            }
        });
        button9.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda58
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.sendEmailFeedback();
            }
        });
        button10.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda59
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.showUsageGuideWebView();
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda60
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SettingsFragment.onViewCreated$lambda$13(this.f$0, view2);
            }
        });
        FragmentActivity activity = getActivity();
        final MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityAdsKt.loadRewardedAdForSupport(mainActivity);
        }
        if (mainActivity != null) {
            Context contextRequireContext = requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            if (ConsentHelperKt.isPrivacyOptionsRequired(contextRequireContext)) {
                textView2.setVisibility(0);
                textView2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda61
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        ConsentHelperKt.showPrivacyOptions(mainActivity);
                    }
                });
            }
        }
        if (requireActivity().getSharedPreferences("AdPrefs", 0).getBoolean("hasSupporterBadge", false)) {
            if (lottieAnimationView != null) {
                lottieAnimationView.setVisibility(0);
            }
            if (textView4 != null) {
                textView4.setVisibility(0);
            }
        } else {
            if (lottieAnimationView != null) {
                lottieAnimationView.setVisibility(8);
            }
            if (textView4 != null) {
                textView4.setVisibility(8);
            }
        }
        if (Build.VERSION.SDK_INT >= 33) {
            Bundle arguments = getArguments();
            if (arguments != null) {
                uri = (Uri) arguments.getParcelable(ARG_RESTORE_BACKUP_URI, Uri.class);
            } else {
                uri = null;
            }
        } else {
            Bundle arguments2 = getArguments();
            if (arguments2 != null) {
                uri = (Uri) arguments2.getParcelable(ARG_RESTORE_BACKUP_URI);
            } else {
                uri = null;
            }
        }
        if (uri != null) {
            Bundle arguments3 = getArguments();
            if (arguments3 != null) {
                arguments3.remove(ARG_RESTORE_BACKUP_URI);
            }
            view.post(new Runnable() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda62
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.prepareBackupImport(uri);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(SettingsFragment settingsFragment, View view) {
        new WifiTransferDialog().show(settingsFragment.getChildFragmentManager(), "WifiTransferDialog");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$1(SettingsFragment settingsFragment, View view) {
        new HomeSectionsConfigDialog().show(settingsFragment.getChildFragmentManager(), "HomeSectionsConfigDialog");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$2(SettingsFragment settingsFragment, View view) {
        Button button = settingsFragment.btnBackupExport;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBackupExport");
            button = null;
        }
        button.performClick();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$3(View view, ScrollView scrollView, View view2) {
        if (view == null || scrollView == null) {
            return;
        }
        scrollView.smoothScrollTo(0, view.getTop());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$4(View view, ScrollView scrollView, View view2) {
        if (view == null || scrollView == null) {
            return;
        }
        scrollView.smoothScrollTo(0, view.getTop());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$5(View view, ScrollView scrollView, View view2) {
        if (view == null || scrollView == null) {
            return;
        }
        scrollView.smoothScrollTo(0, view.getTop());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$6(View view, ScrollView scrollView, View view2) {
        if (view == null || scrollView == null) {
            return;
        }
        scrollView.smoothScrollTo(0, view.getTop());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$7(View view, ScrollView scrollView, View view2) {
        if (view == null || scrollView == null) {
            return;
        }
        scrollView.smoothScrollTo(0, view.getTop());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$10(SettingsFragment settingsFragment, View view) {
        FragmentActivity activity = settingsFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityAdsKt.showSupportAd(mainActivity);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$13(SettingsFragment settingsFragment, View view) {
        try {
            settingsFragment.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://oktay2617.github.io/gunes-tv-privacy/")));
        } catch (Exception unused) {
            Toast.makeText(settingsFragment.getContext(), settingsFragment.getString(R.string.settings_browser_not_found), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showDnsTestWebView() {
        WebView webView = new WebView(requireContext());
        webView.getSettings().setJavaScriptEnabled(true);
        webView.getSettings().setDomStorageEnabled(true);
        webView.setWebViewClient(new WebViewClient());
        webView.loadUrl("https://browserleaks.com/dns");
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_dns_test_title).setView(webView).setPositiveButton(R.string.common_close, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showSpeedTestDialog() {
        new SpeedTestDialog().show(getChildFragmentManager(), "SpeedTestDialog");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showUsageGuideWebView() {
        final ProgressBar progressBar = new ProgressBar(requireContext());
        progressBar.setIndeterminate(true);
        final WebView webView = new WebView(requireContext());
        webView.getSettings().setJavaScriptEnabled(true);
        webView.getSettings().setDomStorageEnabled(true);
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        webView.setWebViewClient(new WebViewClient() { // from class: com.gunes.tv.SettingsFragment.showUsageGuideWebView.1
            @Override // android.webkit.WebViewClient
            public void onPageStarted(WebView view, String url, Bitmap favicon) {
                progressBar.setVisibility(0);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                progressBar.setVisibility(8);
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
                if (request == null || !request.isForMainFrame()) {
                    return;
                }
                SettingsFragment.showUsageGuideWebView$loadFallback(booleanRef, webView, this);
            }
        });
        FrameLayout frameLayout = new FrameLayout(requireContext());
        frameLayout.setLayoutParams(new ViewGroup.LayoutParams(-1, (int) (frameLayout.getResources().getDisplayMetrics().heightPixels * 0.75f)));
        frameLayout.addView(webView, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(progressBar, new FrameLayout.LayoutParams(-2, -2, 17));
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_usage_guide_title).setView(frameLayout).setNegativeButton(R.string.settings_open_in_browser, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showUsageGuideWebView$lambda$3(this.f$0, dialogInterface, i);
            }
        }).setPositiveButton(R.string.common_close, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda19
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showUsageGuideWebView$lambda$4(dialogInterface, i);
            }
        }).show();
        webView.loadUrl(this.USAGE_GUIDE_REMOTE_URL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showUsageGuideWebView$loadFallback(Ref.BooleanRef booleanRef, WebView webView, SettingsFragment settingsFragment) {
        if (booleanRef.element) {
            return;
        }
        booleanRef.element = true;
        webView.loadUrl(settingsFragment.USAGE_GUIDE_FALLBACK_ASSET_URL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showUsageGuideWebView$lambda$3(SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        try {
            settingsFragment.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(settingsFragment.USAGE_GUIDE_REMOTE_URL)));
        } catch (Exception unused) {
            Toast.makeText(settingsFragment.getContext(), settingsFragment.getString(R.string.settings_browser_not_found), 0).show();
        }
    }

    private final void setupLanguageSelection() {
        AppLanguageManager appLanguageManager = AppLanguageManager.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        updateLanguageButtonText(appLanguageManager.getSavedLanguageTag(contextRequireContext));
        Button button = this.btnLanguageSelect;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnLanguageSelect");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showLanguageDialog();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showLanguageDialog() {
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        String[] strArr = {getString(R.string.settings_language_system), getString(R.string.settings_language_turkish), getString(R.string.settings_language_english), getString(R.string.settings_language_french), getString(R.string.settings_language_german), getString(R.string.settings_language_spanish), getString(R.string.settings_language_italian), getString(R.string.settings_language_portuguese), getString(R.string.settings_language_swedish), getString(R.string.settings_language_bulgarian), getString(R.string.settings_language_romanian), getString(R.string.settings_language_dutch), getString(R.string.settings_language_greek), getString(R.string.settings_language_japanese), getString(R.string.settings_language_russian), getString(R.string.settings_language_azerbaijani), getString(R.string.settings_language_georgian)};
        final String[] strArr2 = {"system", "tr", "en", "fr", "de", "es", "it", "pt", "sv", "bg", "ro", "nl", "el", "ja", "ru", AppLanguageManager.LANGUAGE_AZERBAIJANI, "ka"};
        Integer numValueOf = Integer.valueOf(ArraysKt.indexOf(strArr2, AppLanguageManager.INSTANCE.getSavedLanguageTag(contextRequireContext)));
        if (numValueOf.intValue() < 0) {
            numValueOf = null;
        }
        new AlertDialog.Builder(contextRequireContext).setTitle(R.string.settings_language_dialog_title).setSingleChoiceItems(strArr, numValueOf != null ? numValueOf.intValue() : 0, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda32
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showLanguageDialog$lambda$1(strArr2, contextRequireContext, this, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLanguageDialog$lambda$1(String[] strArr, Context context, SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        String str = (i < 0 || i >= strArr.length) ? "system" : strArr[i];
        AppLanguageManager.INSTANCE.applyLanguage(context, str, true);
        settingsFragment.updateLanguageButtonText(str);
        dialogInterface.dismiss();
        settingsFragment.requireActivity().recreate();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:69:0x00de  */
    private final void updateLanguageButtonText(String languageTag) {
        int i;
        switch (languageTag) {
            case "az":
                i = R.string.settings_language_azerbaijani;
                break;
            case "bg":
                i = R.string.settings_language_bulgarian;
                break;
            case "de":
                i = R.string.settings_language_german;
                break;
            case "el":
                i = R.string.settings_language_greek;
                break;
            case "en":
                i = R.string.settings_language_english;
                break;
            case "es":
                i = R.string.settings_language_spanish;
                break;
            case "fr":
                i = R.string.settings_language_french;
                break;
            case "it":
                i = R.string.settings_language_italian;
                break;
            case "ja":
                i = R.string.settings_language_japanese;
                break;
            case "ka":
                i = R.string.settings_language_georgian;
                break;
            case "nl":
                i = R.string.settings_language_dutch;
                break;
            case "pt":
                i = R.string.settings_language_portuguese;
                break;
            case "ro":
                i = R.string.settings_language_romanian;
                break;
            case "ru":
                i = R.string.settings_language_russian;
                break;
            case "sv":
                i = R.string.settings_language_swedish;
                break;
            case "tr":
                i = R.string.settings_language_turkish;
                break;
            default:
                i = R.string.settings_language_system;
                break;
        }
        Button button = this.btnLanguageSelect;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnLanguageSelect");
            button = null;
        }
        button.setText(getString(R.string.settings_language_button_format, getString(i)));
    }

    private final void setupThemeSelection() {
        final SharedPreferences sharedPreferences = requireActivity().getSharedPreferences(this.PREFS_NAME, 0);
        updateThemeButtonText(sharedPreferences.getInt(this.THEME_KEY, -1));
        Button button = this.btnThemeSelect;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnThemeSelect");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsFragment.setupThemeSelection$lambda$0(sharedPreferences, this, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupThemeSelection$lambda$0(SharedPreferences sharedPreferences, SettingsFragment settingsFragment, View view) {
        int i = sharedPreferences.getInt(settingsFragment.THEME_KEY, -1);
        Intrinsics.checkNotNull(sharedPreferences);
        settingsFragment.showThemeDialog(i, sharedPreferences);
    }

    private final void setupKeyboardSelection() {
        updateKeyboardButtonText();
        Button button = this.btnKeyboardSelect;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnKeyboardSelect");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showKeyboardTypeDialog();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showKeyboardTypeDialog() {
        String[] strArr = {getString(R.string.settings_keyboard_type_app), getString(R.string.settings_keyboard_type_system)};
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        boolean zAreEqual = Intrinsics.areEqual(searchKeyboardPreference.getKeyboardType(contextRequireContext), "system");
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_keyboard_type_title).setSingleChoiceItems(strArr, zAreEqual ? 1 : 0, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda26
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showKeyboardTypeDialog$lambda$0(this.f$0, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showKeyboardTypeDialog$lambda$0(SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        String str = i == 1 ? "system" : SearchKeyboardPreference.TYPE_APP;
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = settingsFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        searchKeyboardPreference.setKeyboardType(contextRequireContext, str);
        settingsFragment.updateKeyboardButtonText();
        dialogInterface.dismiss();
    }

    private final void updateKeyboardButtonText() {
        int i;
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (Intrinsics.areEqual(searchKeyboardPreference.getKeyboardType(contextRequireContext), "system")) {
            i = R.string.settings_keyboard_type_system;
        } else {
            i = R.string.settings_keyboard_type_app;
        }
        Button button = this.btnKeyboardSelect;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnKeyboardSelect");
            button = null;
        }
        button.setText(getString(R.string.settings_keyboard_button_format, getString(i)));
    }

    private final void setupAdvancedColorCustomization() {
        Button button = this.btnAdvancedColorCustomize;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAdvancedColorCustomize");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showAdvancedColorCustomizationList();
            }
        });
    }

    private final void setupBackupActions() {
        Button button = this.btnBackupExport;
        Button button2 = null;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBackupExport");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsFragment.setupBackupActions$lambda$0(this.f$0, view);
            }
        });
        Button button3 = this.btnBackupImport;
        if (button3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBackupImport");
        } else {
            button2 = button3;
        }
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.launchBackupImport();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupBackupActions$lambda$0(final SettingsFragment settingsFragment, View view) {
        String string = settingsFragment.getString(R.string.settings_backup_export_picker_title);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        String string2 = settingsFragment.getString(R.string.settings_backup_export_picker_message);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        String string3 = settingsFragment.getString(R.string.settings_backup_export);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        settingsFragment.showBackupSectionPicker(string, string2, string3, ArraysKt.toSet(BackupSection.values()), new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda34
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.setupBackupActions$lambda$0$0(this.f$0, (Set) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupBackupActions$lambda$0$0(final SettingsFragment settingsFragment, final Set selectedSections) {
        Intrinsics.checkNotNullParameter(selectedSections, "selectedSections");
        settingsFragment.showBackupPasswordDialog(true, new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda28
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.setupBackupActions$lambda$0$0$0(this.f$0, selectedSections, (String) obj);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupBackupActions$lambda$0$0$0(SettingsFragment settingsFragment, Set set, String str) {
        settingsFragment.launchBackupExport(set, str);
        return Unit.INSTANCE;
    }

    static /* synthetic */ void launchBackupExport$default(SettingsFragment settingsFragment, Set set, String str, int i, Object obj) {
        if ((i & 2) != 0) {
            str = null;
        }
        settingsFragment.launchBackupExport(set, str);
    }

    private final void launchBackupExport(Set<? extends BackupSection> sections, String password) {
        if (supportsCreateDocumentPicker()) {
            this.pendingExportSections = sections;
            this.pendingExportPassword = password;
            try {
                this.exportBackupLauncher.launch(AppBackupManager.INSTANCE.buildSuggestedFileName());
                return;
            } catch (Exception e) {
                this.pendingExportSections = SetsKt.emptySet();
                this.pendingExportPassword = null;
                Log.w(this.TAG_FEEDBACK, "CreateDocument başlatılamadı, yerel yedeğe düşülüyor", e);
            }
        }
        File fileCreateLocalBackupFile = getBackupManager().createLocalBackupFile();
        Uri uriFromFile = Uri.fromFile(fileCreateLocalBackupFile);
        Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(...)");
        exportBackup(uriFromFile, sections, fileCreateLocalBackupFile, password);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void launchBackupImport() {
        if (supportsOpenDocumentPicker()) {
            try {
                this.importBackupLauncher.launch(new String[]{"*/*"});
                return;
            } catch (Exception e) {
                Log.w(this.TAG_FEEDBACK, "OpenDocument başlatılamadı, alternatif içe aktarma deneniyor", e);
            }
        }
        if (supportsGetContentPicker()) {
            try {
                this.importBackupGetContentLauncher.launch("*/*");
                return;
            } catch (Exception e2) {
                Log.w(this.TAG_FEEDBACK, "GetContent başlatılamadı, yerel yedek listesi açılıyor", e2);
            }
        }
        showLocalBackupImportPicker();
    }

    private final void showLocalBackupImportPicker() {
        final List<File> listListLocalBackupFiles = getBackupManager().listLocalBackupFiles();
        if (listListLocalBackupFiles.isEmpty()) {
            new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_backup_local_import_title).setMessage(getString(R.string.settings_backup_local_import_empty, getBackupManager().getLocalBackupDirectory().getAbsolutePath())).setPositiveButton(R.string.common_close, (DialogInterface.OnClickListener) null).show();
            return;
        }
        List<File> list = listListLocalBackupFiles;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(buildLocalBackupListLabel((File) it.next()));
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_backup_local_import_title).setMessage(R.string.settings_backup_local_import_message).setItems((String[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda45
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showLocalBackupImportPicker$lambda$0(this.f$0, listListLocalBackupFiles, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLocalBackupImportPicker$lambda$0(SettingsFragment settingsFragment, List list, DialogInterface dialogInterface, int i) {
        Uri uriFromFile = Uri.fromFile((File) list.get(i));
        Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(...)");
        settingsFragment.prepareBackupImport(uriFromFile);
    }

    private final String buildLocalBackupListLabel(File file) {
        String str;
        String str2 = DateFormat.getDateTimeInstance(2, 3).format(new Date(file.lastModified()));
        String absolutePath = file.getAbsolutePath();
        Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
        if (StringsKt.contains((CharSequence) absolutePath, (CharSequence) "/backups", true)) {
            str = "";
        } else {
            String absolutePath2 = file.getAbsolutePath();
            Intrinsics.checkNotNullExpressionValue(absolutePath2, "getAbsolutePath(...)");
            if (StringsKt.contains((CharSequence) absolutePath2, (CharSequence) "/Download", true)) {
                str = " " + getString(R.string.settings_backup_location_downloads);
            } else {
                str = " " + getString(R.string.settings_backup_location_external);
            }
        }
        return file.getName() + str + "\n" + str2;
    }

    private final boolean supportsCreateDocumentPicker() {
        Intent intent = new Intent("android.intent.action.CREATE_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("application/zip");
        return canLaunchDocumentIntent(intent);
    }

    private final boolean supportsOpenDocumentPicker() {
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        return canLaunchDocumentIntent(intent);
    }

    private final boolean supportsGetContentPicker() {
        Intent intent = new Intent("android.intent.action.GET_CONTENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        return canLaunchDocumentIntent(intent);
    }

    private final boolean canLaunchDocumentIntent(Intent intent) {
        List<ResolveInfo> listQueryIntentActivitiesCompat = queryIntentActivitiesCompat(intent);
        if ((listQueryIntentActivitiesCompat instanceof Collection) && listQueryIntentActivitiesCompat.isEmpty()) {
            return false;
        }
        Iterator<T> it = listQueryIntentActivitiesCompat.iterator();
        while (it.hasNext()) {
            if (!isBrokenTvDocumentsStub((ResolveInfo) it.next())) {
                return true;
            }
        }
        return false;
    }

    private final List<ResolveInfo> queryIntentActivitiesCompat(Intent intent) {
        PackageManager packageManager = requireContext().getPackageManager();
        if (Build.VERSION.SDK_INT >= 33) {
            List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, PackageManager.ResolveInfoFlags.of(0L));
            Intrinsics.checkNotNull(listQueryIntentActivities);
            return listQueryIntentActivities;
        }
        List<ResolveInfo> listQueryIntentActivities2 = packageManager.queryIntentActivities(intent, 0);
        Intrinsics.checkNotNull(listQueryIntentActivities2);
        return listQueryIntentActivities2;
    }

    private final boolean isBrokenTvDocumentsStub(ResolveInfo resolveInfo) {
        ActivityInfo activityInfo = resolveInfo.activityInfo;
        if (activityInfo == null) {
            return false;
        }
        String str = activityInfo.packageName;
        if (str == null) {
            str = "";
        }
        String str2 = activityInfo.name;
        return Intrinsics.areEqual(str, "com.google.android.tv.frameworkpackagestubs") || StringsKt.contains((CharSequence) (str2 != null ? str2 : ""), (CharSequence) "DocumentsStub", true);
    }

    static /* synthetic */ void exportBackup$default(SettingsFragment settingsFragment, Uri uri, Set set, File file, String str, int i, Object obj) {
        if ((i & 4) != 0) {
            file = null;
        }
        if ((i & 8) != 0) {
            str = null;
        }
        settingsFragment.exportBackup(uri, set, file, str);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SettingsFragment$exportBackup$1, reason: invalid class name */
    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SettingsFragment$exportBackup$1", f = "SettingsFragment.kt", i = {0, 0, 0}, l = {664}, m = "invokeSuspend", n = {"$this$launch", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-SettingsFragment$exportBackup$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ File $localBackupFile;
        final /* synthetic */ String $password;
        final /* synthetic */ Set<BackupSection> $sections;
        final /* synthetic */ Uri $uri;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass1(Uri uri, Set<? extends BackupSection> set, String str, File file, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$uri = uri;
            this.$sections = set;
            this.$password = str;
            this.$localBackupFile = file;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = SettingsFragment.this.new AnonymousClass1(this.$uri, this.$sections, this.$password, this.$localBackupFile, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            String str;
            Object objM11376constructorimpl2;
            final File file;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    SettingsFragment settingsFragment = SettingsFragment.this;
                    Uri uri = this.$uri;
                    Set<BackupSection> set = this.$sections;
                    String str2 = this.$password;
                    Result.Companion companion = Result.INSTANCE;
                    AppBackupManager backupManager = settingsFragment.getBackupManager();
                    this.L$0 = coroutineScope;
                    this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                    this.I$0 = 0;
                    this.label = 1;
                    obj = backupManager.exportToUri(uri, set, str2, this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                objM11376constructorimpl = Result.m11376constructorimpl((BackupExportResult) obj);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            final SettingsFragment settingsFragment2 = SettingsFragment.this;
            File file2 = this.$localBackupFile;
            Uri uri2 = this.$uri;
            if (Result.m11383isSuccessimpl(objM11376constructorimpl)) {
                BackupExportResult backupExportResult = (BackupExportResult) objM11376constructorimpl;
                settingsFragment2.hideBackupProgress();
                if (settingsFragment2.isAdded()) {
                    String string = settingsFragment2.getString(R.string.settings_backup_export_success, Boxing.boxInt(backupExportResult.getPreferenceFileCount()), Boxing.boxInt(backupExportResult.getVodSourceCount()), Boxing.boxInt(backupExportResult.getBackedUpFileCount()), Boxing.boxInt(backupExportResult.getSkippedFileCount()));
                    if (backupExportResult.isEncrypted()) {
                        str = "\n🔒 " + settingsFragment2.getString(R.string.settings_backup_password_enter_title);
                    } else {
                        str = "";
                    }
                    String str3 = string + str;
                    AlertDialog.Builder positiveButton = new AlertDialog.Builder(settingsFragment2.requireContext()).setTitle(R.string.settings_backup_export).setPositiveButton(R.string.common_close, (DialogInterface.OnClickListener) null);
                    if (file2 == null) {
                        try {
                            Result.Companion companion3 = Result.INSTANCE;
                            File file3 = new File(settingsFragment2.requireContext().getCacheDir(), AppBackupManager.INSTANCE.buildSuggestedFileName());
                            InputStream inputStreamOpenInputStream = settingsFragment2.requireContext().getContentResolver().openInputStream(uri2);
                            if (inputStreamOpenInputStream != null) {
                                InputStream inputStream = inputStreamOpenInputStream;
                                try {
                                    InputStream inputStream2 = inputStream;
                                    FileOutputStream fileOutputStream = new FileOutputStream(file3);
                                    try {
                                        long jCopyTo$default = ByteStreamsKt.copyTo$default(inputStream2, fileOutputStream, 0, 2, null);
                                        CloseableKt.closeFinally(fileOutputStream, null);
                                        Boxing.boxLong(jCopyTo$default);
                                        CloseableKt.closeFinally(inputStream, null);
                                    } catch (Throwable th2) {
                                        try {
                                            throw th2;
                                        } catch (Throwable th3) {
                                            CloseableKt.closeFinally(fileOutputStream, th2);
                                            throw th3;
                                        }
                                    }
                                } catch (Throwable th4) {
                                    try {
                                        throw th4;
                                    } catch (Throwable th5) {
                                        CloseableKt.closeFinally(inputStream, th4);
                                        throw th5;
                                    }
                                }
                            }
                            objM11376constructorimpl2 = Result.m11376constructorimpl(file3);
                        } catch (Throwable th6) {
                            Result.Companion companion4 = Result.INSTANCE;
                            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th6));
                        }
                        file = (File) (Result.m11382isFailureimpl(objM11376constructorimpl2) ? null : objM11376constructorimpl2);
                    } else {
                        file = file2;
                    }
                    if (file != null && file.exists()) {
                        positiveButton.setNeutralButton(R.string.settings_backup_share_btn, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$exportBackup$1$$ExternalSyntheticLambda0
                            @Override // android.content.DialogInterface.OnClickListener
                            public final void onClick(DialogInterface dialogInterface, int i2) {
                                SettingsFragment.access$shareBackupFile(settingsFragment2, file);
                            }
                        });
                    }
                    if (file2 != null) {
                        positiveButton.setMessage(str3 + "\n\n" + settingsFragment2.getString(R.string.settings_backup_local_export_saved, file2.getAbsolutePath()));
                    } else {
                        positiveButton.setMessage(str3);
                    }
                    positiveButton.show();
                }
            }
            File file4 = this.$localBackupFile;
            SettingsFragment settingsFragment3 = SettingsFragment.this;
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                if (file4 != null) {
                    Boxing.boxBoolean(file4.delete());
                }
                settingsFragment3.hideBackupProgress();
                if (settingsFragment3.isAdded()) {
                    settingsFragment3.showBackupError(thM11379exceptionOrNullimpl);
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void exportBackup(Uri uri, Set<? extends BackupSection> sections, File localBackupFile, String password) {
        String string = getString(R.string.settings_backup_progress_export);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        showBackupProgress(string);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(uri, sections, password, localBackupFile, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void shareBackupFile(File file) {
        try {
            Uri uriForFile = FileProvider.getUriForFile(requireContext(), requireContext().getPackageName() + ".fileprovider", file);
            Intent intent = new Intent("android.intent.action.SEND");
            intent.setType("application/zip");
            intent.putExtra("android.intent.extra.STREAM", uriForFile);
            intent.addFlags(1);
            startActivity(Intent.createChooser(intent, getString(R.string.settings_backup_share_title)));
        } catch (Exception e) {
            Context contextRequireContext = requireContext();
            int i = R.string.settings_backup_share_error_format;
            String localizedMessage = e.getLocalizedMessage();
            if (localizedMessage == null) {
                localizedMessage = "";
            }
            Toast.makeText(contextRequireContext, getString(i, localizedMessage), 0).show();
        }
    }

    private final void showBackupPasswordDialog(boolean isExport, final Function1<? super String, Unit> onPasswordEntered) {
        String string;
        String string2;
        final EditText editText = new EditText(requireContext());
        editText.setInputType(129);
        if (isExport) {
            string = getString(R.string.settings_backup_password_protect_hint);
        } else {
            string = getString(R.string.settings_backup_password_enter_hint);
        }
        editText.setHint(string);
        LinearLayout linearLayout = new LinearLayout(requireContext());
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(24.0f), dp(12.0f), dp(24.0f), dp(8.0f));
        linearLayout.addView(editText);
        if (isExport) {
            string2 = getString(R.string.settings_backup_password_protect_title);
        } else {
            string2 = getString(R.string.settings_backup_password_enter_title);
        }
        Intrinsics.checkNotNull(string2);
        String string3 = isExport ? null : getString(R.string.settings_backup_password_enter_message);
        AlertDialog.Builder title = new AlertDialog.Builder(requireContext()).setTitle(string2);
        if (string3 != null) {
            title.setMessage(string3);
        }
        title.setView(linearLayout).setPositiveButton(isExport ? R.string.settings_backup_export : R.string.settings_backup_import, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda49
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showBackupPasswordDialog$lambda$3(editText, onPasswordEntered, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBackupPasswordDialog$lambda$3(EditText editText, Function1 function1, DialogInterface dialogInterface, int i) {
        String string;
        Editable text = editText.getText();
        String str = null;
        String string2 = (text == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        String str2 = string2;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            str = string2;
        }
        function1.invoke(str);
    }

    public final void startImportFromUri(Uri uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        prepareBackupImport(uri);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SettingsFragment$prepareBackupImport$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SettingsFragment$prepareBackupImport$1", f = "SettingsFragment.kt", i = {0, 1, 1, 1, 1}, l = {782, 798}, m = "invokeSuspend", n = {"$this$launch", "$this$launch", "effectiveUri", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-SettingsFragment$prepareBackupImport$1$1"}, s = {"L$0", "L$0", "L$1", "L$2", "I$0"}, v = 1)
    static final class C06721 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Uri $uri;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;
        final /* synthetic */ SettingsFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06721(Uri uri, SettingsFragment settingsFragment, Continuation<? super C06721> continuation) {
            super(2, continuation);
            this.$uri = uri;
            this.this$0 = settingsFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06721 c06721 = new C06721(this.$uri, this.this$0, continuation);
            c06721.L$0 = obj;
            return c06721;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06721) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:29:0x0096  */
        /* JADX WARN: Code duplicated, block: B:31:0x00a2  */
        /* JADX WARN: Code duplicated, block: B:33:0x00b0  */
        /* JADX WARN: Code duplicated, block: B:35:0x00bc  */
        /* JADX WARN: Code duplicated, block: B:39:0x00d0  */
        /* JADX WARN: Code duplicated, block: B:40:0x00e4  */
        /* JADX WARN: Code duplicated, block: B:43:0x010c  */
        /* JADX WARN: Code duplicated, block: B:45:0x0115  */
        /* JADX WARN: Code duplicated, block: B:54:0x00bf A[SYNTHETIC] */
        /* JADX WARN: Instruction removed from duplicated block: B:31:0x00a2, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Uri uri;
            SettingsFragment settingsFragment;
            final Uri uri2;
            Object objM11376constructorimpl;
            final SettingsFragment settingsFragment2;
            SettingsFragment settingsFragment3;
            Throwable thM11379exceptionOrNullimpl;
            final BackupPreviewResult backupPreviewResult;
            BackupSection[] backupSectionArrValues;
            ArrayList arrayList;
            Set set;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.L$0 = coroutineScope;
                    this.label = 1;
                    obj = BuildersKt.withContext(Dispatchers.getIO(), new SettingsFragment$prepareBackupImport$1$effectiveUri$1(this.$uri, this.this$0, null), this);
                    if (obj != coroutine_suspended) {
                    }
                    return coroutine_suspended;
                }
                if (i != 1) {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uri2 = (Uri) this.L$1;
                    try {
                        ResultKt.throwOnFailure(obj);
                        objM11376constructorimpl = Result.m11376constructorimpl((BackupPreviewResult) obj);
                    } catch (Throwable th) {
                        th = th;
                        Throwable th2 = th;
                        Result.Companion companion = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                    }
                    settingsFragment2 = this.this$0;
                    if (Result.m11383isSuccessimpl(objM11376constructorimpl)) {
                        backupPreviewResult = (BackupPreviewResult) objM11376constructorimpl;
                        settingsFragment2.hideBackupProgress();
                        if (settingsFragment2.isAdded()) {
                            backupSectionArrValues = BackupSection.values();
                            arrayList = new ArrayList();
                            for (BackupSection backupSection : backupSectionArrValues) {
                                if (backupPreviewResult.getAvailableSections().contains(backupSection)) {
                                    arrayList.add(backupSection);
                                }
                            }
                            set = CollectionsKt.toSet(arrayList);
                            if (set.isEmpty()) {
                                Toast.makeText(settingsFragment2.requireContext(), settingsFragment2.getString(R.string.settings_backup_no_supported_data), 1).show();
                            } else {
                                String string = settingsFragment2.getString(R.string.settings_backup_import_picker_title);
                                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                                String strBuildBackupPreviewMessage = settingsFragment2.buildBackupPreviewMessage(backupPreviewResult);
                                String string2 = settingsFragment2.getString(R.string.settings_backup_import);
                                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                                settingsFragment2.showBackupSectionPicker(string, strBuildBackupPreviewMessage, string2, set, new Function1() { // from class: com.gunes.tv.SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0
                                    @Override // kotlin.jvm.functions.Function1
                                    public final Object invoke(Object obj2) {
                                        return SettingsFragment.C06721.invokeSuspend$lambda$1$1(settingsFragment2, uri2, backupPreviewResult, (Set) obj2);
                                    }
                                });
                            }
                        }
                    }
                    settingsFragment3 = this.this$0;
                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl != null) {
                        settingsFragment3.hideBackupProgress();
                        if (settingsFragment3.isAdded()) {
                            settingsFragment3.showBackupError(thM11379exceptionOrNullimpl);
                        }
                    }
                    return Unit.INSTANCE;
                }
                ResultKt.throwOnFailure(obj);
                Result.Companion companion2 = Result.INSTANCE;
                AppBackupManager backupManager = settingsFragment.getBackupManager();
                Intrinsics.checkNotNull(uri);
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = uri;
                this.L$2 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.I$0 = 0;
                this.label = 2;
                Object backupPreview = backupManager.readBackupPreview(uri, this);
                if (backupPreview != coroutine_suspended) {
                    uri2 = uri;
                    obj = backupPreview;
                    objM11376constructorimpl = Result.m11376constructorimpl((BackupPreviewResult) obj);
                    settingsFragment2 = this.this$0;
                    if (Result.m11383isSuccessimpl(objM11376constructorimpl)) {
                        backupPreviewResult = (BackupPreviewResult) objM11376constructorimpl;
                        settingsFragment2.hideBackupProgress();
                        if (settingsFragment2.isAdded()) {
                            backupSectionArrValues = BackupSection.values();
                            arrayList = new ArrayList();
                            while (i < r7) {
                                if (backupPreviewResult.getAvailableSections().contains(backupSection)) {
                                    arrayList.add(backupSection);
                                }
                            }
                            set = CollectionsKt.toSet(arrayList);
                            if (set.isEmpty()) {
                                Toast.makeText(settingsFragment2.requireContext(), settingsFragment2.getString(R.string.settings_backup_no_supported_data), 1).show();
                            } else {
                                String string3 = settingsFragment2.getString(R.string.settings_backup_import_picker_title);
                                Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                                String strBuildBackupPreviewMessage2 = settingsFragment2.buildBackupPreviewMessage(backupPreviewResult);
                                String string4 = settingsFragment2.getString(R.string.settings_backup_import);
                                Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
                                settingsFragment2.showBackupSectionPicker(string3, strBuildBackupPreviewMessage2, string4, set, new Function1() { // from class: com.gunes.tv.SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0
                                    @Override // kotlin.jvm.functions.Function1
                                    public final Object invoke(Object obj2) {
                                        return SettingsFragment.C06721.invokeSuspend$lambda$1$1(settingsFragment2, uri2, backupPreviewResult, (Set) obj2);
                                    }
                                });
                            }
                        }
                    }
                    settingsFragment3 = this.this$0;
                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl != null) {
                        settingsFragment3.hideBackupProgress();
                        if (settingsFragment3.isAdded()) {
                            settingsFragment3.showBackupError(thM11379exceptionOrNullimpl);
                        }
                    }
                    return Unit.INSTANCE;
                }
                return coroutine_suspended;
            } catch (Throwable th3) {
                th = th3;
                uri2 = uri;
                Throwable th4 = th;
                Result.Companion companion3 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th4));
            }
            uri = (Uri) obj;
            settingsFragment = this.this$0;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$1$1(SettingsFragment settingsFragment, Uri uri, BackupPreviewResult backupPreviewResult, Set set) {
            Intrinsics.checkNotNull(uri);
            settingsFragment.confirmBackupImport(uri, set, backupPreviewResult.isPasswordProtected());
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void prepareBackupImport(Uri uri) {
        String string = getString(R.string.settings_backup_progress_reading);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        showBackupProgress(string);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C06721(uri, this, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void confirmBackupImport(final Uri uri, final Set<? extends BackupSection> sections, final boolean isPasswordProtected) {
        String strJoinToString$default = CollectionsKt.joinToString$default(sectionsInDisplayOrder(sections), "\n", null, null, 0, null, new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda51
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.confirmBackupImport$lambda$0(this.f$0, (BackupSection) obj);
            }
        }, 30, null);
        String[] strArr = {getString(R.string.settings_backup_mode_merge) + "\n" + getString(R.string.settings_backup_mode_merge_desc), getString(R.string.settings_backup_mode_overwrite) + "\n" + getString(R.string.settings_backup_mode_overwrite_desc)};
        final Ref.IntRef intRef = new Ref.IntRef();
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_backup_mode_title).setMessage(strJoinToString$default + "\n\n" + getString(R.string.settings_backup_import_picker_title) + ":").setSingleChoiceItems(strArr, 0, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda52
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                intRef.element = i;
            }
        }).setPositiveButton(R.string.settings_backup_import, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda53
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.confirmBackupImport$lambda$2(intRef, isPasswordProtected, this, uri, sections, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence confirmBackupImport$lambda$0(SettingsFragment settingsFragment, BackupSection section) {
        Intrinsics.checkNotNullParameter(section, "section");
        return "- " + settingsFragment.getString(settingsFragment.getBackupSectionTitleRes(section));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void confirmBackupImport$lambda$2(Ref.IntRef intRef, boolean z, final SettingsFragment settingsFragment, final Uri uri, final Set set, DialogInterface dialogInterface, int i) {
        final RestoreMode restoreMode = intRef.element == 0 ? RestoreMode.MERGE : RestoreMode.OVERWRITE;
        if (z) {
            settingsFragment.showBackupPasswordDialog(false, new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda39
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return SettingsFragment.confirmBackupImport$lambda$2$0(this.f$0, uri, set, restoreMode, (String) obj);
                }
            });
        } else {
            settingsFragment.importBackup(uri, set, restoreMode, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit confirmBackupImport$lambda$2$0(SettingsFragment settingsFragment, Uri uri, Set set, RestoreMode restoreMode, String str) {
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            Toast.makeText(settingsFragment.requireContext(), R.string.settings_backup_password_invalid, 0).show();
            return Unit.INSTANCE;
        }
        settingsFragment.importBackup(uri, set, restoreMode, str);
        return Unit.INSTANCE;
    }

    static /* synthetic */ void importBackup$default(SettingsFragment settingsFragment, Uri uri, Set set, RestoreMode restoreMode, String str, int i, Object obj) {
        if ((i & 4) != 0) {
            restoreMode = RestoreMode.OVERWRITE;
        }
        if ((i & 8) != 0) {
            str = null;
        }
        settingsFragment.importBackup(uri, set, restoreMode, str);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SettingsFragment$importBackup$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SettingsFragment$importBackup$1", f = "SettingsFragment.kt", i = {0, 0, 0}, l = {874}, m = "invokeSuspend", n = {"$this$launch", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-SettingsFragment$importBackup$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
    static final class C06711 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $password;
        final /* synthetic */ RestoreMode $restoreMode;
        final /* synthetic */ Set<BackupSection> $sections;
        final /* synthetic */ Uri $uri;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ SettingsFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06711(Uri uri, SettingsFragment settingsFragment, Set<? extends BackupSection> set, RestoreMode restoreMode, String str, Continuation<? super C06711> continuation) {
            super(2, continuation);
            this.$uri = uri;
            this.this$0 = settingsFragment;
            this.$sections = set;
            this.$restoreMode = restoreMode;
            this.$password = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06711 c06711 = new C06711(this.$uri, this.this$0, this.$sections, this.$restoreMode, this.$password, continuation);
            c06711.L$0 = obj;
            return c06711;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06711) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            C06711 c06711;
            Throwable th;
            Object objM11376constructorimpl;
            Throwable th2;
            String path;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                try {
                    SettingsFragment settingsFragment = this.this$0;
                    Uri uri = this.$uri;
                    Set<BackupSection> set = this.$sections;
                    RestoreMode restoreMode = this.$restoreMode;
                    String str = this.$password;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        AppBackupManager backupManager = settingsFragment.getBackupManager();
                        this.L$0 = coroutineScope;
                        this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                        this.I$0 = 0;
                        this.label = 1;
                        c06711 = this;
                        try {
                            obj = backupManager.importFromUri(uri, set, restoreMode, str, c06711);
                            if (obj == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            th = th;
                            Result.Companion companion2 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                    } catch (Throwable th4) {
                        th = th4;
                        c06711 = this;
                        th = th;
                        Result.Companion companion3 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                } catch (Throwable th5) {
                    th = th5;
                    c06711 = this;
                    th2 = th;
                    path = c06711.$uri.getPath();
                    if (path != null || !StringsKt.contains$default((CharSequence) path, (CharSequence) "staged_import.gunesbackup", false, 2, (Object) null)) {
                        throw th2;
                    }
                    Uri uri2 = c06711.$uri;
                    try {
                        Result.Companion companion4 = Result.INSTANCE;
                        String path2 = uri2.getPath();
                        Intrinsics.checkNotNull(path2);
                        Result.m11376constructorimpl(Boxing.boxBoolean(new File(path2).delete()));
                        throw th2;
                    } catch (Throwable th6) {
                        Result.Companion companion5 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th6));
                        throw th2;
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                try {
                    ResultKt.throwOnFailure(obj);
                    c06711 = this;
                } catch (Throwable th7) {
                    th = th7;
                    c06711 = this;
                    try {
                        Result.Companion companion6 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    } catch (Throwable th8) {
                        th = th8;
                        th2 = th;
                        path = c06711.$uri.getPath();
                        if (path != null) {
                            throw th2;
                        }
                        throw th2;
                    }
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl((BackupImportResult) obj);
            SettingsFragment settingsFragment2 = c06711.this$0;
            if (Result.m11383isSuccessimpl(objM11376constructorimpl)) {
                BackupImportResult backupImportResult = (BackupImportResult) objM11376constructorimpl;
                settingsFragment2.hideBackupProgress();
                if (settingsFragment2.isAdded()) {
                    settingsFragment2.showImportCompletedDialog(backupImportResult);
                }
            }
            SettingsFragment settingsFragment3 = c06711.this$0;
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                settingsFragment3.hideBackupProgress();
                if (settingsFragment3.isAdded()) {
                    settingsFragment3.showBackupError(thM11379exceptionOrNullimpl);
                }
            }
            String path3 = c06711.$uri.getPath();
            if (path3 != null && StringsKt.contains$default((CharSequence) path3, (CharSequence) "staged_import.gunesbackup", false, 2, (Object) null)) {
                Uri uri3 = c06711.$uri;
                try {
                    Result.Companion companion7 = Result.INSTANCE;
                    String path4 = uri3.getPath();
                    Intrinsics.checkNotNull(path4);
                    Result.m11376constructorimpl(Boxing.boxBoolean(new File(path4).delete()));
                } catch (Throwable th9) {
                    Result.Companion companion8 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th9));
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void importBackup(Uri uri, Set<? extends BackupSection> sections, RestoreMode restoreMode, String password) {
        String string = getString(R.string.settings_backup_progress_import);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        showBackupProgress(string);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C06711(uri, this, sections, restoreMode, password, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String buildBackupPreviewMessage(BackupPreviewResult preview) {
        String string;
        String str;
        String appVersionName = preview.getAppVersionName();
        if (StringsKt.isBlank(appVersionName)) {
            appVersionName = getString(R.string.common_unknown);
            Intrinsics.checkNotNullExpressionValue(appVersionName, "getString(...)");
        }
        String str2 = appVersionName;
        if (preview.getCreatedAtEpochMs() > 0) {
            string = DateFormat.getDateTimeInstance(2, 3).format(new Date(preview.getCreatedAtEpochMs()));
        } else {
            string = getString(R.string.common_unknown);
        }
        if (preview.isPasswordProtected()) {
            str = "\n🔒 " + getString(R.string.settings_backup_password_enter_title);
        } else {
            str = "";
        }
        return getString(R.string.settings_backup_import_picker_message, str2, string) + str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showBackupSectionPicker(String title, String message, String confirmLabel, Set<? extends BackupSection> availableSections, final Function1<? super Set<? extends BackupSection>, Unit> onConfirm) {
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final LinkedHashMap linkedHashMap = new LinkedHashMap();
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(24.0f), dp(20.0f), dp(24.0f), dp(12.0f));
        TextView textView = new TextView(contextRequireContext);
        textView.setText(message);
        textView.setPadding(0, 0, 0, dp(12.0f));
        linearLayout.addView(textView, new LinearLayout.LayoutParams(-1, -2));
        final CheckBox checkBox = new CheckBox(contextRequireContext);
        checkBox.setText(getString(R.string.settings_backup_select_all));
        checkBox.setPadding(0, 0, 0, dp(8.0f));
        linearLayout.addView(checkBox, new LinearLayout.LayoutParams(-1, -2));
        for (BackupSection backupSection : sectionsInDisplayOrder(availableSections)) {
            LinearLayout linearLayout2 = new LinearLayout(contextRequireContext);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(0, 0, 0, dp(10.0f));
            CheckBox checkBox2 = new CheckBox(contextRequireContext);
            checkBox2.setText(getString(getBackupSectionTitleRes(backupSection)));
            checkBox2.setChecked(true);
            TextView textView2 = new TextView(contextRequireContext);
            textView2.setText(getString(getBackupSectionDescriptionRes(backupSection)));
            textView2.setPadding(dp(32.0f), 0, 0, 0);
            linearLayout2.addView(checkBox2, new LinearLayout.LayoutParams(-1, -2));
            linearLayout2.addView(textView2, new LinearLayout.LayoutParams(-1, -2));
            linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
            linkedHashMap.put(backupSection, checkBox2);
        }
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda46
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                SettingsFragment.showBackupSectionPicker$lambda$5(booleanRef, linkedHashMap, compoundButton, z);
            }
        });
        Collection collectionValues = linkedHashMap.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        Iterator it = collectionValues.iterator();
        while (it.hasNext()) {
            ((CheckBox) it.next()).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda47
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    SettingsFragment.showBackupSectionPicker$lambda$6$0(booleanRef, checkBox, linkedHashMap, compoundButton, z);
                }
            });
        }
        showBackupSectionPicker$syncSelectAllState(booleanRef, checkBox, linkedHashMap);
        ScrollView scrollView = new ScrollView(contextRequireContext);
        scrollView.addView(linearLayout);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(contextRequireContext).setTitle(title).setView(scrollView).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).setPositiveButton(confirmLabel, (DialogInterface.OnClickListener) null).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda48
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                SettingsFragment.showBackupSectionPicker$lambda$8(alertDialogCreate, linkedHashMap, contextRequireContext, this, onConfirm, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    private static final void showBackupSectionPicker$syncSelectAllState(Ref.BooleanRef booleanRef, CheckBox checkBox, LinkedHashMap<BackupSection, CheckBox> linkedHashMap) {
        if (booleanRef.element) {
            return;
        }
        boolean z = true;
        booleanRef.element = true;
        Collection<CheckBox> collectionValues = linkedHashMap.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        Collection<CheckBox> collection = collectionValues;
        if (!collection.isEmpty()) {
            Iterator<T> it = collection.iterator();
            while (it.hasNext()) {
                if (!((CheckBox) it.next()).isChecked()) {
                    z = false;
                    break;
                }
            }
        }
        checkBox.setChecked(z);
        booleanRef.element = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBackupSectionPicker$lambda$5(Ref.BooleanRef booleanRef, LinkedHashMap linkedHashMap, CompoundButton compoundButton, boolean z) {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        if (booleanRef.element) {
            return;
        }
        booleanRef.element = true;
        Collection collectionValues = linkedHashMap.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        Iterator it = collectionValues.iterator();
        while (it.hasNext()) {
            ((CheckBox) it.next()).setChecked(z);
        }
        booleanRef.element = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBackupSectionPicker$lambda$6$0(Ref.BooleanRef booleanRef, CheckBox checkBox, LinkedHashMap linkedHashMap, CompoundButton compoundButton, boolean z) {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        showBackupSectionPicker$syncSelectAllState(booleanRef, checkBox, linkedHashMap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBackupSectionPicker$lambda$8(final AlertDialog alertDialog, final LinkedHashMap linkedHashMap, final Context context, final SettingsFragment settingsFragment, final Function1 function1, DialogInterface dialogInterface) {
        alertDialog.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda44
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsFragment.showBackupSectionPicker$lambda$8$0(linkedHashMap, context, settingsFragment, alertDialog, function1, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBackupSectionPicker$lambda$8$0(LinkedHashMap linkedHashMap, Context context, SettingsFragment settingsFragment, AlertDialog alertDialog, Function1 function1, View view) {
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            if (((CheckBox) entry.getValue()).isChecked()) {
                linkedHashMap2.put(entry.getKey(), entry.getValue());
            }
        }
        Set set = CollectionsKt.toSet(linkedHashMap2.keySet());
        if (set.isEmpty()) {
            Toast.makeText(context, settingsFragment.getString(R.string.settings_backup_select_at_least_one), 0).show();
        } else {
            alertDialog.dismiss();
            function1.invoke(set);
        }
    }

    private final List<BackupSection> sectionsInDisplayOrder(Set<? extends BackupSection> sections) {
        BackupSection[] backupSectionArrValues = BackupSection.values();
        ArrayList arrayList = new ArrayList();
        for (BackupSection backupSection : backupSectionArrValues) {
            if (sections.contains(backupSection)) {
                arrayList.add(backupSection);
            }
        }
        return arrayList;
    }

    private final int getBackupSectionTitleRes(BackupSection section) {
        switch (WhenMappings.$EnumSwitchMapping$0[section.ordinal()]) {
            case 1:
                return R.string.settings_backup_section_live_sources;
            case 2:
                return R.string.settings_backup_section_live_activity;
            case 3:
                return R.string.settings_backup_section_vod;
            case 4:
                return R.string.settings_backup_section_language;
            case 5:
                return R.string.settings_backup_section_appearance;
            case 6:
                return R.string.settings_backup_section_search_history;
            case 7:
                return R.string.settings_backup_section_subtitle;
            case 8:
                return R.string.settings_backup_section_player;
            case 9:
                return R.string.settings_backup_section_browser;
            case 10:
                return R.string.settings_backup_section_security;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    private final int getBackupSectionDescriptionRes(BackupSection section) {
        switch (WhenMappings.$EnumSwitchMapping$0[section.ordinal()]) {
            case 1:
                return R.string.settings_backup_section_live_sources_desc;
            case 2:
                return R.string.settings_backup_section_live_activity_desc;
            case 3:
                return R.string.settings_backup_section_vod_desc;
            case 4:
                return R.string.settings_backup_section_language_desc;
            case 5:
                return R.string.settings_backup_section_appearance_desc;
            case 6:
                return R.string.settings_backup_section_search_history_desc;
            case 7:
                return R.string.settings_backup_section_subtitle_desc;
            case 8:
                return R.string.settings_backup_section_player_desc;
            case 9:
                return R.string.settings_backup_section_browser_desc;
            case 10:
                return R.string.settings_backup_section_security_desc;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showImportCompletedDialog(BackupImportResult result) {
        String str;
        if (result.getRestoreMode() == RestoreMode.MERGE) {
            str = " (" + getString(R.string.settings_backup_mode_merge) + ")";
        } else {
            str = " (" + getString(R.string.settings_backup_mode_overwrite) + ")";
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_backup_restart_title).setMessage(getString(R.string.settings_backup_import_success, Integer.valueOf(result.getPreferenceFileCount()), Integer.valueOf(result.getVodSourceCount()), Integer.valueOf(result.getRestoredFileCount())) + str + "\n\n" + getString(R.string.settings_backup_restart_message)).setCancelable(false).setPositiveButton(R.string.settings_backup_restart_now, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda50
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.restartApplication();
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void restartApplication() {
        Intent intent = new Intent(requireContext(), (Class<?>) SplashActivity.class);
        intent.addFlags(268468224);
        startActivity(intent);
        requireActivity().finish();
    }

    private final void showBackupProgress(String message) {
        hideBackupProgress();
        LinearLayout linearLayout = new LinearLayout(requireContext());
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(dp(24.0f), dp(20.0f), dp(24.0f), dp(12.0f));
        ProgressBar progressBar = new ProgressBar(requireContext());
        progressBar.setIndeterminate(true);
        linearLayout.addView(progressBar, new LinearLayout.LayoutParams(-2, -2));
        TextView textView = new TextView(requireContext());
        textView.setText(message);
        textView.setPadding(0, dp(16.0f), 0, 0);
        textView.setGravity(17);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(-2, -2));
        AlertDialog alertDialogCreate = new AlertDialog.Builder(requireContext()).setView(linearLayout).setCancelable(false).create();
        alertDialogCreate.show();
        this.backupProgressDialog = alertDialogCreate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void hideBackupProgress() {
        AlertDialog alertDialog = this.backupProgressDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        this.backupProgressDialog = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:9:0x0013  */
    public final void showBackupError(Throwable error) {
        String message = error.getMessage();
        if (message == null) {
            message = getString(R.string.common_error);
            Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
        } else {
            if (StringsKt.isBlank(message)) {
                message = null;
            }
            if (message == null) {
                message = getString(R.string.common_error);
                Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
            }
        }
        Toast.makeText(requireContext(), getString(R.string.settings_backup_error, message), 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAdvancedColorCustomizationList() {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final List<AppColorSetting> settings = AppColorCustomizationCatalog.INSTANCE.getSettings();
        List<AppColorSetting> list = settings;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (AppColorSetting appColorSetting : list) {
            int iDefaultForCustomization = AppColors.INSTANCE.defaultForCustomization(contextRequireContext, appColorSetting.getKey());
            SpannableString spannableString = new SpannableString("■ " + appColorSetting.title(contextRequireContext));
            spannableString.setSpan(new ForegroundColorSpan(iDefaultForCustomization), 0, 1, 33);
            arrayList.add(spannableString);
        }
        List mutableList = CollectionsKt.toMutableList((Collection) arrayList);
        String string = getString(R.string.settings_advanced_color_reset_all);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        mutableList.add(string);
        new AlertDialog.Builder(contextRequireContext).setTitle(R.string.settings_advanced_color_title).setItems((CharSequence[]) mutableList.toArray(new CharSequence[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda43
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showAdvancedColorCustomizationList$lambda$1(settings, this, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_close, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAdvancedColorCustomizationList$lambda$1(List list, SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        if (i == list.size()) {
            settingsFragment.showResetAllCustomColorsDialog();
        } else {
            settingsFragment.showSingleColorEditor((AppColorSetting) list.get(i));
        }
    }

    private final void showSingleColorEditor(final AppColorSetting setting) {
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        String strTitle = setting.title(contextRequireContext);
        int iDefaultForCustomization = AppColors.INSTANCE.defaultForCustomization(contextRequireContext, setting.getKey());
        final Ref.IntRef intRef = new Ref.IntRef();
        intRef.element = Color.alpha(iDefaultForCustomization);
        float[] fArr = new float[3];
        Color.colorToHSV(iDefaultForCustomization, fArr);
        final View view = new View(contextRequireContext);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, (int) (view.getResources().getDisplayMetrics().density * 56.0f));
        layoutParams.bottomMargin = (int) (view.getResources().getDisplayMetrics().density * 12.0f);
        view.setLayoutParams(layoutParams);
        view.setBackgroundColor(iDefaultForCustomization);
        final TouchColorGridView touchColorGridView = new TouchColorGridView(contextRequireContext, null, 2, null);
        touchColorGridView.setId(View.generateViewId());
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(220.0f));
        layoutParams2.bottomMargin = dp(12.0f);
        touchColorGridView.setLayoutParams(layoutParams2);
        TouchColorGridView.setColor$default(touchColorGridView, iDefaultForCustomization, false, 2, null);
        final TextView textView = new TextView(contextRequireContext);
        textView.setTextColor(AppColors.INSTANCE.text(contextRequireContext));
        textView.setTextSize(14.0f);
        textView.setText(getString(R.string.settings_color_selected_hex_format, AppColorCustomizationPrefs.INSTANCE.formatHex(iDefaultForCustomization)));
        textView.setPadding(0, 0, 0, dp(8.0f));
        TextView textView2 = new TextView(contextRequireContext);
        textView2.setTextColor(AppColors.INSTANCE.textMuted(contextRequireContext));
        textView2.setTextSize(13.0f);
        textView2.setText(getString(R.string.settings_color_hue));
        final SeekBar seekBar = new SeekBar(contextRequireContext);
        seekBar.setId(View.generateViewId());
        seekBar.setMax(360);
        seekBar.setProgress(RangesKt.coerceIn(MathKt.roundToInt(fArr[0]), 0, 360));
        final TextView textView3 = new TextView(contextRequireContext);
        textView3.setTextColor(AppColors.INSTANCE.textMuted(contextRequireContext));
        textView3.setTextSize(13.0f);
        textView3.setText(getString(R.string.settings_color_alpha_percent, Integer.valueOf(MathKt.roundToInt((intRef.element / 255.0f) * 100.0f))));
        final SeekBar seekBar2 = new SeekBar(contextRequireContext);
        seekBar2.setId(View.generateViewId());
        seekBar2.setMax(255);
        seekBar2.setProgress(intRef.element);
        touchColorGridView.setOnColorChanged(new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.showSingleColorEditor$lambda$8(touchColorGridView, intRef, view, textView, this, textView3, ((Integer) obj).intValue());
            }
        });
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.gunes.tv.SettingsFragment.showSingleColorEditor.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int progress, boolean fromUser) {
                touchColorGridView.setHue(progress, true);
            }
        });
        seekBar2.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.gunes.tv.SettingsFragment.showSingleColorEditor.3
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int progress, boolean fromUser) {
                intRef.element = RangesKt.coerceIn(progress, 0, 255);
                SettingsFragment.showSingleColorEditor$updatePreviewFromPicker(touchColorGridView, intRef, view, textView, this, textView3);
            }
        });
        View.OnTouchListener onTouchListener = new View.OnTouchListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda11
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return SettingsFragment.showSingleColorEditor$lambda$9(view2, motionEvent);
            }
        };
        touchColorGridView.setOnTouchListener(onTouchListener);
        seekBar.setOnTouchListener(onTouchListener);
        seekBar2.setOnTouchListener(onTouchListener);
        TextView textView4 = new TextView(contextRequireContext);
        textView4.setTextColor(AppColors.INSTANCE.textMuted(contextRequireContext));
        textView4.setTextSize(13.0f);
        textView4.setText(getString(R.string.settings_color_presets));
        textView4.setPadding(0, dp(8.0f), 0, dp(6.0f));
        GridLayout gridLayoutCreatePresetColorGrid = createPresetColorGrid(contextRequireContext, new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.showSingleColorEditor$lambda$11(touchColorGridView, intRef, seekBar2, seekBar, view, textView, this, textView3, ((Integer) obj).intValue());
            }
        });
        View childAt = gridLayoutCreatePresetColorGrid.getChildAt(0);
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        int i = (int) (linearLayout.getResources().getDisplayMetrics().density * 20.0f);
        linearLayout.setPadding(i, (int) (linearLayout.getResources().getDisplayMetrics().density * 8.0f), i, 0);
        linearLayout.addView(view);
        linearLayout.addView(textView);
        linearLayout.addView(touchColorGridView);
        linearLayout.addView(textView2);
        linearLayout.addView(seekBar);
        linearLayout.addView(textView3);
        linearLayout.addView(seekBar2);
        linearLayout.addView(textView4);
        linearLayout.addView(gridLayoutCreatePresetColorGrid);
        ScrollView scrollView = new ScrollView(contextRequireContext);
        scrollView.setFillViewport(true);
        scrollView.addView(linearLayout, new ViewGroup.LayoutParams(-1, -2));
        LinearLayout linearLayout2 = new LinearLayout(contextRequireContext);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(GravityCompat.END);
        linearLayout2.setPadding(dp(12.0f), dp(8.0f), dp(12.0f), dp(8.0f));
        Button button = new Button(contextRequireContext);
        button.setId(View.generateViewId());
        button.setText(getString(R.string.common_save));
        button.setTextColor(AppColors.INSTANCE.categoryActionText(contextRequireContext));
        button.setBackgroundTintList(ColorStateList.valueOf(AppColors.INSTANCE.categoryActionActiveBackground(contextRequireContext)));
        button.setAllCaps(false);
        Button button2 = new Button(contextRequireContext);
        button2.setId(View.generateViewId());
        button2.setText(getString(R.string.common_default));
        button2.setTextColor(AppColors.INSTANCE.categoryActionText(contextRequireContext));
        button2.setBackgroundTintList(ColorStateList.valueOf(AppColors.INSTANCE.categoryActionInactiveBackground(contextRequireContext)));
        button2.setAllCaps(false);
        final Button button3 = new Button(contextRequireContext);
        button3.setId(View.generateViewId());
        button3.setText(getString(R.string.common_back));
        button3.setTextColor(AppColors.INSTANCE.categoryActionText(contextRequireContext));
        button3.setBackgroundTintList(ColorStateList.valueOf(AppColors.INSTANCE.categoryActionInactiveBackground(contextRequireContext)));
        button3.setAllCaps(false);
        touchColorGridView.setNextFocusUpId(button3.getId());
        touchColorGridView.setNextFocusDownId(seekBar.getId());
        seekBar.setNextFocusUpId(touchColorGridView.getId());
        seekBar.setNextFocusDownId(seekBar2.getId());
        seekBar2.setNextFocusUpId(seekBar.getId());
        Iterator it = CollectionsKt.listOf((Object[]) new Button[]{button3, button2, button}).iterator();
        while (it.hasNext()) {
            ((Button) it.next()).setNextFocusDownId(touchColorGridView.getId());
        }
        if (childAt != null && childAt.getId() != -1) {
            seekBar2.setNextFocusDownId(childAt.getId());
            int iMin = Math.min(gridLayoutCreatePresetColorGrid.getChildCount(), gridLayoutCreatePresetColorGrid.getColumnCount());
            for (int i2 = 0; i2 < iMin; i2++) {
                View childAt2 = gridLayoutCreatePresetColorGrid.getChildAt(i2);
                if (childAt2 != null) {
                    childAt2.setNextFocusUpId(seekBar2.getId());
                }
            }
        }
        linearLayout2.addView(button3, showSingleColorEditor$actionLp(this));
        linearLayout2.addView(button2, showSingleColorEditor$actionLp(this));
        linearLayout2.addView(button, showSingleColorEditor$actionLp(this));
        LinearLayout linearLayout3 = new LinearLayout(contextRequireContext);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(linearLayout2);
        linearLayout3.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(contextRequireContext).setTitle(strTitle).setMessage(getString(R.string.settings_color_picker_description_format, strTitle)).setView(linearLayout3).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        booleanRef.element = true;
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SettingsFragment.showSingleColorEditor$lambda$21(touchColorGridView, intRef, contextRequireContext, setting, booleanRef, alertDialogCreate, this, view2);
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SettingsFragment.showSingleColorEditor$lambda$22(contextRequireContext, setting, booleanRef, alertDialogCreate, this, view2);
            }
        });
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda16
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                SettingsFragment.showSingleColorEditor$lambda$24(booleanRef, this, dialogInterface);
            }
        });
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda17
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                SettingsFragment.showSingleColorEditor$lambda$25(button3, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSingleColorEditor$updatePreviewFromPicker(TouchColorGridView touchColorGridView, Ref.IntRef intRef, View view, TextView textView, SettingsFragment settingsFragment, TextView textView2) {
        int selectedColor = touchColorGridView.getSelectedColor(intRef.element);
        view.setBackgroundColor(selectedColor);
        textView.setText(settingsFragment.getString(R.string.settings_color_selected_hex_format, AppColorCustomizationPrefs.INSTANCE.formatHex(selectedColor)));
        textView2.setText(settingsFragment.getString(R.string.settings_color_alpha_percent, Integer.valueOf(MathKt.roundToInt((intRef.element / 255.0f) * 100.0f))));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showSingleColorEditor$lambda$8(TouchColorGridView touchColorGridView, Ref.IntRef intRef, View view, TextView textView, SettingsFragment settingsFragment, TextView textView2, int i) {
        showSingleColorEditor$updatePreviewFromPicker(touchColorGridView, intRef, view, textView, settingsFragment, textView2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:10:0x0011  */
    /* JADX WARN: Code duplicated, block: B:12:0x0017  */
    /* JADX WARN: Code duplicated, block: B:13:0x001b  */
    /* JADX WARN: Code duplicated, block: B:15:0x0021  */
    public static final boolean showSingleColorEditor$lambda$9(View view, MotionEvent motionEvent) {
        ViewParent parent;
        ViewParent parent2;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            parent = view.getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        } else if (actionMasked == 1) {
            parent2 = view.getParent();
            if (parent2 != null) {
                parent2.requestDisallowInterceptTouchEvent(false);
            }
        } else if (actionMasked == 2) {
            parent = view.getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        } else if (actionMasked == 3) {
            parent2 = view.getParent();
            if (parent2 != null) {
                parent2.requestDisallowInterceptTouchEvent(false);
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showSingleColorEditor$lambda$11(TouchColorGridView touchColorGridView, Ref.IntRef intRef, SeekBar seekBar, SeekBar seekBar2, View view, TextView textView, SettingsFragment settingsFragment, TextView textView2, int i) {
        touchColorGridView.setColor(i, true);
        intRef.element = Color.alpha(i);
        seekBar.setProgress(intRef.element);
        seekBar2.setProgress(RangesKt.coerceIn(MathKt.roundToInt(touchColorGridView.getHue()), 0, 360));
        showSingleColorEditor$updatePreviewFromPicker(touchColorGridView, intRef, view, textView, settingsFragment, textView2);
        return Unit.INSTANCE;
    }

    private static final LinearLayout.LayoutParams showSingleColorEditor$actionLp(SettingsFragment settingsFragment) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginStart(settingsFragment.dp(8.0f));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSingleColorEditor$lambda$21(TouchColorGridView touchColorGridView, Ref.IntRef intRef, Context context, AppColorSetting appColorSetting, Ref.BooleanRef booleanRef, AlertDialog alertDialog, SettingsFragment settingsFragment, View view) {
        AppColorCustomizationPrefs.INSTANCE.setColor(context, appColorSetting.getKey(), touchColorGridView.getSelectedColor(intRef.element));
        booleanRef.element = false;
        alertDialog.dismiss();
        settingsFragment.requireActivity().recreate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSingleColorEditor$lambda$22(Context context, AppColorSetting appColorSetting, Ref.BooleanRef booleanRef, AlertDialog alertDialog, SettingsFragment settingsFragment, View view) {
        AppColorCustomizationPrefs.INSTANCE.clearColor(context, appColorSetting.getKey());
        booleanRef.element = false;
        alertDialog.dismiss();
        settingsFragment.requireActivity().recreate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSingleColorEditor$lambda$24(Ref.BooleanRef booleanRef, final SettingsFragment settingsFragment, DialogInterface dialogInterface) {
        View view;
        if (booleanRef.element && settingsFragment.isAdded() && (view = settingsFragment.getView()) != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda55
                @Override // java.lang.Runnable
                public final void run() {
                    SettingsFragment.showSingleColorEditor$lambda$24$0(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSingleColorEditor$lambda$24$0(SettingsFragment settingsFragment) {
        if (settingsFragment.isAdded()) {
            settingsFragment.showAdvancedColorCustomizationList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSingleColorEditor$lambda$25(final Button button, DialogInterface dialogInterface) {
        button.post(new Runnable() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                button.requestFocus();
            }
        });
    }

    private final GridLayout createPresetColorGrid(final Context context, final Function1<? super Integer, Unit> onColorPicked) {
        List listListOf = CollectionsKt.listOf((Object[]) new Integer[]{Integer.valueOf(Color.parseColor("#FFE53935")), Integer.valueOf(Color.parseColor("#FFD81B60")), Integer.valueOf(Color.parseColor("#FF8E24AA")), Integer.valueOf(Color.parseColor("#FF5E35B1")), Integer.valueOf(Color.parseColor("#FF3949AB")), Integer.valueOf(Color.parseColor("#FF1E88E5")), Integer.valueOf(Color.parseColor("#FF039BE5")), Integer.valueOf(Color.parseColor("#FF00ACC1")), Integer.valueOf(Color.parseColor("#FF00897B")), Integer.valueOf(Color.parseColor("#FF43A047")), Integer.valueOf(Color.parseColor("#FF7CB342")), Integer.valueOf(Color.parseColor("#FFC0CA33")), Integer.valueOf(Color.parseColor("#FFFDD835")), Integer.valueOf(Color.parseColor("#FFFFB300")), Integer.valueOf(Color.parseColor("#FFFB8C00")), Integer.valueOf(Color.parseColor("#FFF4511E")), Integer.valueOf(Color.parseColor("#FF6D4C41")), Integer.valueOf(Color.parseColor("#FF757575")), Integer.valueOf(Color.parseColor("#FF546E7A")), Integer.valueOf(Color.parseColor("#FFFFFFFF")), Integer.valueOf(Color.parseColor("#FF000000"))});
        GridLayout gridLayout = new GridLayout(context);
        gridLayout.setColumnCount(7);
        int i = 0;
        gridLayout.setUseDefaultMargins(false);
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        for (Object obj : listListOf) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final int iIntValue = ((Number) obj).intValue();
            View view = new View(context);
            view.setId(View.generateViewId());
            GridLayout.LayoutParams layoutParams = new GridLayout.LayoutParams();
            layoutParams.rowSpec = GridLayout.spec(i2 / 7);
            layoutParams.columnSpec = GridLayout.spec(i2 % 7);
            layoutParams.width = dp(32.0f);
            layoutParams.height = dp(32.0f);
            layoutParams.setMargins(dp(4.0f), dp(4.0f), dp(4.0f), dp(4.0f));
            view.setLayoutParams(layoutParams);
            view.setBackground(createPresetColorGrid$lambda$0$buildSwatchBackground(context, this, iIntValue, false));
            view.setClickable(true);
            view.setFocusable(true);
            view.setFocusableInTouchMode(true);
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SettingsFragment.createPresetColorGrid$lambda$0$1$0$1(onColorPicked, iIntValue, view2);
                }
            });
            view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda22
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    SettingsFragment.createPresetColorGrid$lambda$0$1$0$2(iIntValue, context, this, view2, z);
                }
            });
            arrayList.add(view);
            gridLayout.addView(view);
            i2 = i3;
        }
        for (Object obj2 : arrayList) {
            int i4 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            View view2 = (View) obj2;
            int i5 = i % 7;
            if (i5 != 0) {
                view2.setNextFocusLeftId(((View) arrayList.get(i - 1)).getId());
            }
            if (i5 != 6 && i4 < arrayList.size()) {
                view2.setNextFocusRightId(((View) arrayList.get(i4)).getId());
            }
            int i6 = i - 7;
            if (i6 >= 0) {
                view2.setNextFocusUpId(((View) arrayList.get(i6)).getId());
            }
            int i7 = i + 7;
            if (i7 < arrayList.size()) {
                view2.setNextFocusDownId(((View) arrayList.get(i7)).getId());
            }
            i = i4;
        }
        return gridLayout;
    }

    private static final GradientDrawable createPresetColorGrid$lambda$0$buildSwatchBackground(Context context, SettingsFragment settingsFragment, int i, boolean z) {
        GradientDrawable gradientDrawableBuildRoundedRect = UiColorDrawables.INSTANCE.buildRoundedRect(context, i, 8.0f);
        gradientDrawableBuildRoundedRect.setStroke(settingsFragment.dp(z ? 2.0f : 1.0f), z ? AppColors.INSTANCE.focus(context) : AppColors.INSTANCE.border(context));
        return gradientDrawableBuildRoundedRect;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createPresetColorGrid$lambda$0$1$0$1(Function1 function1, int i, View view) {
        function1.invoke(Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createPresetColorGrid$lambda$0$1$0$2(int i, Context context, SettingsFragment settingsFragment, View view, boolean z) {
        view.setBackground(createPresetColorGrid$lambda$0$buildSwatchBackground(context, settingsFragment, i, z));
        view.setScaleX(z ? 1.08f : 1.0f);
        view.setScaleY(z ? 1.08f : 1.0f);
    }

    private final int dp(float value) {
        return MathKt.roundToInt(value * getResources().getDisplayMetrics().density);
    }

    private final void showResetAllCustomColorsDialog() {
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_advanced_color_reset_all).setMessage(R.string.settings_advanced_color_reset_confirm).setPositiveButton(R.string.settings_reset, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showResetAllCustomColorsDialog$lambda$0(this.f$0, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showResetAllCustomColorsDialog$lambda$0(SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
        Context contextRequireContext = settingsFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        appColorCustomizationPrefs.clearAll(contextRequireContext);
        settingsFragment.requireActivity().recreate();
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0021 A[PHI: r1
      0x0021: PHI (r1v7 int) = (r1v6 int), (r1v8 int) binds: [B:5:0x001b, B:7:0x001e] A[DONT_GENERATE, DONT_INLINE]] */
    private final void showThemeDialog(int currentMode, final SharedPreferences sharedPrefs) {
        String[] strArr = {getString(R.string.settings_theme_option_system), getString(R.string.settings_theme_option_day), getString(R.string.settings_theme_option_night)};
        int i = 0;
        if (currentMode != -1) {
            int i2 = 1;
            if (currentMode != 1) {
                i2 = 2;
                if (currentMode == 2) {
                    i = i2;
                }
            } else {
                i = i2;
            }
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_theme_select_title).setSingleChoiceItems(strArr, i, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda25
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                SettingsFragment.showThemeDialog$lambda$0(sharedPrefs, this, dialogInterface, i3);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:9:0x000a A[PHI: r1
      0x000a: PHI (r1v1 int) = (r1v0 int), (r1v2 int) binds: [B:5:0x0004, B:7:0x0007] A[DONT_GENERATE, DONT_INLINE]] */
    public static final void showThemeDialog$lambda$0(SharedPreferences sharedPreferences, SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        int i2 = -1;
        if (i != 0) {
            int i3 = 1;
            if (i != 1) {
                i3 = 2;
                if (i == 2) {
                    i2 = i3;
                }
            } else {
                i2 = i3;
            }
        }
        sharedPreferences.edit().putInt(settingsFragment.THEME_KEY, i2).apply();
        AppCompatDelegate.setDefaultNightMode(i2);
        dialogInterface.dismiss();
        settingsFragment.requireActivity().recreate();
    }

    private final void updateThemeButtonText(int mode) {
        int i;
        if (mode == -1) {
            i = R.string.settings_theme_option_system;
        } else if (mode == 1) {
            i = R.string.settings_theme_option_day;
        } else if (mode == 2) {
            i = R.string.settings_theme_option_night;
        } else {
            i = R.string.settings_theme_option_system;
        }
        Button button = this.btnThemeSelect;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnThemeSelect");
            button = null;
        }
        button.setText(getString(R.string.settings_theme_button_format, getString(i)));
    }

    public final void updateVpnSwitchState$app_release(boolean isActivated) {
        if (this.vpnSwitch == null) {
            return;
        }
        Log.d(this.TAG_VPN, "Broadcast alındı, Switch güncelleniyor: " + isActivated);
        SwitchMaterial switchMaterial = this.vpnSwitch;
        SwitchMaterial switchMaterial2 = null;
        if (switchMaterial == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vpnSwitch");
            switchMaterial = null;
        }
        switchMaterial.setOnCheckedChangeListener(null);
        SwitchMaterial switchMaterial3 = this.vpnSwitch;
        if (switchMaterial3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vpnSwitch");
            switchMaterial3 = null;
        }
        switchMaterial3.setChecked(isActivated);
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, isActivated);
        SwitchMaterial switchMaterial4 = this.vpnSwitch;
        if (switchMaterial4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vpnSwitch");
        } else {
            switchMaterial2 = switchMaterial4;
        }
        switchMaterial2.setOnCheckedChangeListener(this.vpnSwitchListener);
    }

    public final void setupVpnSwitch$app_release() {
        SwitchMaterial switchMaterial = this.vpnSwitch;
        if (switchMaterial == null) {
            return;
        }
        SwitchMaterial switchMaterial2 = null;
        if (switchMaterial == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vpnSwitch");
            switchMaterial = null;
        }
        switchMaterial.setOnCheckedChangeListener(null);
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        boolean zIsVpnActivatedInPrefs = VpnHelperKt.isVpnActivatedInPrefs(contextRequireContext);
        boolean z = zIsVpnActivatedInPrefs && (VpnHelperKt.getVpnControlAvailability(contextRequireContext) == VpnControlAvailability.READY);
        if (zIsVpnActivatedInPrefs != z) {
            VpnHelperKt.setVpnActivatedInPrefs(contextRequireContext, z);
        }
        SwitchMaterial switchMaterial3 = this.vpnSwitch;
        if (switchMaterial3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vpnSwitch");
            switchMaterial3 = null;
        }
        switchMaterial3.setChecked(z);
        SwitchMaterial switchMaterial4 = this.vpnSwitch;
        if (switchMaterial4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vpnSwitch");
        } else {
            switchMaterial2 = switchMaterial4;
        }
        switchMaterial2.setOnCheckedChangeListener(this.vpnSwitchListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showInstallDialog() {
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_install_required_title).setMessage(R.string.settings_install_required_message).setPositiveButton(R.string.settings_download, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda23
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showInstallDialog$lambda$0(this.f$0, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInstallDialog$lambda$0(SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        try {
            try {
                settingsFragment.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("market://details?id=app.sundnsguard")));
            } catch (Exception unused) {
                Toast.makeText(settingsFragment.requireContext(), settingsFragment.getString(R.string.settings_market_not_found), 1).show();
            }
        } catch (Exception unused2) {
            settingsFragment.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://play.google.com/store/apps/details?id=app.sundnsguard")));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showVpnCompatibilityDialog() {
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_vpn_control_unavailable_title).setMessage(R.string.settings_vpn_control_unavailable_message).setPositiveButton(R.string.common_ok, (DialogInterface.OnClickListener) null).show();
    }

    private final String getAppVersion() {
        String str;
        PackageManager packageManager;
        try {
            FragmentActivity activity = getActivity();
            PackageInfo packageInfo = (activity == null || (packageManager = activity.getPackageManager()) == null) ? null : packageManager.getPackageInfo(requireActivity().getPackageName(), 0);
            if (packageInfo != null && (str = packageInfo.versionName) != null) {
                return str;
            }
            String string = getString(R.string.common_unknown);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return string;
        } catch (Exception unused) {
            String string2 = getString(R.string.common_error);
            Intrinsics.checkNotNull(string2);
            return string2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void sendEmailFeedback() {
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_feedback_include_logs_title).setMessage(R.string.settings_feedback_include_logs_message).setPositiveButton(R.string.settings_feedback_include_logs_action, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda36
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.sendEmailFeedback$lambda$0(this.f$0, dialogInterface, i);
            }
        }).setNegativeButton(R.string.settings_feedback_send_without_logs, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda37
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.openFeedbackEmailComposer$default(this.f$0, null, 1, null);
            }
        }).setNeutralButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void sendEmailFeedback$lambda$0(SettingsFragment settingsFragment, DialogInterface dialogInterface, int i) {
        Context context = settingsFragment.getContext();
        if (context == null) {
            return;
        }
        Toast.makeText(context, settingsFragment.getString(R.string.settings_feedback_preparing_logs), 0).show();
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(settingsFragment), null, null, new SettingsFragment$sendEmailFeedback$1$1(settingsFragment, context, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void openFeedbackEmailComposer$default(SettingsFragment settingsFragment, Uri uri, int i, Object obj) {
        if ((i & 1) != 0) {
            uri = null;
        }
        settingsFragment.openFeedbackEmailComposer(uri);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void openFeedbackEmailComposer(Uri logAttachmentUri) {
        String string = getString(R.string.settings_feedback_subject);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        showFeedbackEmailAppPicker(string, buildFeedbackBody(), logAttachmentUri);
    }

    private final void showFeedbackEmailAppPicker(final String subject, final String body, final Uri logAttachmentUri) {
        final List<FeedbackTargetApp> feedbackTargetApps = getFeedbackTargetApps();
        if (feedbackTargetApps.isEmpty()) {
            Toast.makeText(requireContext(), getString(R.string.settings_email_app_not_found), 0).show();
            return;
        }
        List<FeedbackTargetApp> list = feedbackTargetApps;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((FeedbackTargetApp) it.next()).getLabel());
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.settings_feedback_chooser_title).setItems((String[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda20
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsFragment.showFeedbackEmailAppPicker$lambda$1(this.f$0, feedbackTargetApps, subject, body, logAttachmentUri, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showFeedbackEmailAppPicker$lambda$1(SettingsFragment settingsFragment, List list, String str, String str2, Uri uri, DialogInterface dialogInterface, int i) {
        settingsFragment.launchFeedbackTargetApp((FeedbackTargetApp) list.get(i), str, str2, uri);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x006e  */
    /* JADX WARN: Code duplicated, block: B:28:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:44:0x00f9  */
    private final List<FeedbackTargetApp> getFeedbackTargetApps() {
        String string;
        FeedbackTargetApp feedbackTargetApp;
        String string2;
        String str;
        String string3;
        String string4;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        PackageManager packageManager = contextRequireContext.getPackageManager();
        List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(new Intent("android.intent.action.SENDTO", Uri.parse(MailTo.MAILTO_SCHEME)), 0);
        Intrinsics.checkNotNullExpressionValue(listQueryIntentActivities, "queryIntentActivities(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = listQueryIntentActivities.iterator();
        while (true) {
            FeedbackTargetApp feedbackTargetApp2 = null;
            if (!it.hasNext()) {
                break;
            }
            ResolveInfo resolveInfo = (ResolveInfo) it.next();
            ActivityInfo activityInfo = resolveInfo.activityInfo;
            if (activityInfo != null) {
                String str2 = activityInfo.packageName;
                CharSequence charSequenceLoadLabel = resolveInfo.loadLabel(packageManager);
                if (charSequenceLoadLabel == null || (string3 = charSequenceLoadLabel.toString()) == null || (string4 = StringsKt.trim((CharSequence) string3).toString()) == null) {
                    str = str2;
                } else {
                    str = string4.length() > 0 ? string4 : null;
                    if (str == null) {
                        str = str2;
                    }
                }
                Intrinsics.checkNotNull(str);
                Intrinsics.checkNotNull(str2);
                String name = activityInfo.name;
                Intrinsics.checkNotNullExpressionValue(name, "name");
                feedbackTargetApp2 = new FeedbackTargetApp(str, str2, name, FeedbackTargetMode.EMAIL);
            }
            if (feedbackTargetApp2 != null) {
                arrayList.add(feedbackTargetApp2);
            }
        }
        ArrayList arrayList2 = arrayList;
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.TEXT", getString(R.string.settings_feedback_subject));
        List<ResolveInfo> listQueryIntentActivities2 = packageManager.queryIntentActivities(intent, 0);
        Intrinsics.checkNotNullExpressionValue(listQueryIntentActivities2, "queryIntentActivities(...)");
        ArrayList arrayList3 = new ArrayList();
        for (ResolveInfo resolveInfo2 : listQueryIntentActivities2) {
            ActivityInfo activityInfo2 = resolveInfo2.activityInfo;
            if (activityInfo2 == null) {
                feedbackTargetApp = null;
            } else {
                String str3 = activityInfo2.packageName;
                if (this.FEEDBACK_SHARE_PACKAGES.contains(str3)) {
                    CharSequence charSequenceLoadLabel2 = resolveInfo2.loadLabel(packageManager);
                    if (charSequenceLoadLabel2 == null || (string2 = charSequenceLoadLabel2.toString()) == null || (string = StringsKt.trim((CharSequence) string2).toString()) == null) {
                        string = str3;
                    } else {
                        if (string.length() <= 0) {
                            string = null;
                        }
                        if (string == null) {
                            string = str3;
                        }
                    }
                    Intrinsics.checkNotNull(string);
                    Intrinsics.checkNotNull(str3);
                    String name2 = activityInfo2.name;
                    Intrinsics.checkNotNullExpressionValue(name2, "name");
                    feedbackTargetApp = new FeedbackTargetApp(string, str3, name2, FeedbackTargetMode.SHARE);
                } else {
                    feedbackTargetApp = null;
                }
            }
            if (feedbackTargetApp != null) {
                arrayList3.add(feedbackTargetApp);
            }
        }
        List listPlus = CollectionsKt.plus((Collection) arrayList2, (Iterable) arrayList3);
        HashSet hashSet = new HashSet();
        ArrayList arrayList4 = new ArrayList();
        for (Object obj : listPlus) {
            if (hashSet.add(((FeedbackTargetApp) obj).getPackageName())) {
                arrayList4.add(obj);
            }
        }
        return CollectionsKt.sortedWith(arrayList4, new Comparator() { // from class: com.gunes.tv.SettingsFragment$getFeedbackTargetApps$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                String lowerCase = ((SettingsFragment.FeedbackTargetApp) t).getLabel().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String lowerCase2 = ((SettingsFragment.FeedbackTargetApp) t2).getLabel().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                return ComparisonsKt.compareValues(lowerCase, lowerCase2);
            }
        });
    }

    private final void launchFeedbackTargetApp(FeedbackTargetApp app, String subject, String body, Uri logAttachmentUri) {
        Intent intent;
        String str;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        PackageManager packageManager = contextRequireContext.getPackageManager();
        try {
            int i = WhenMappings.$EnumSwitchMapping$1[app.getMode().ordinal()];
            if (i != 1) {
                if (i != 2) {
                    throw new NoWhenBranchMatchedException();
                }
                if (logAttachmentUri != null) {
                    contextRequireContext.grantUriPermission(app.getPackageName(), logAttachmentUri, 1);
                }
                intent = new Intent("android.intent.action.SEND");
                intent.setClassName(app.getPackageName(), app.getActivityName());
                intent.setType("text/plain");
                intent.putExtra("android.intent.extra.TEXT", body);
                if (logAttachmentUri != null) {
                    intent.putExtra("android.intent.extra.STREAM", logAttachmentUri);
                    intent.setClipData(ClipData.newUri(contextRequireContext.getContentResolver(), this.FEEDBACK_LOG_FILE_NAME, logAttachmentUri));
                    intent.addFlags(1);
                }
                str = subject;
            } else if (logAttachmentUri == null) {
                Intent intent2 = new Intent("android.intent.action.SENDTO", Uri.parse(MailTo.MAILTO_SCHEME + this.FEEDBACK_EMAIL + "?subject=" + Uri.encode(subject) + "&body=" + Uri.encode(body)));
                intent2.setClassName(app.getPackageName(), app.getActivityName());
                str = subject;
                intent = intent2;
            } else {
                contextRequireContext.grantUriPermission(app.getPackageName(), logAttachmentUri, 1);
                intent = new Intent("android.intent.action.SEND");
                intent.setClassName(app.getPackageName(), app.getActivityName());
                intent.setType("text/plain");
                intent.putExtra("android.intent.extra.EMAIL", new String[]{this.FEEDBACK_EMAIL});
                str = subject;
                intent.putExtra("android.intent.extra.SUBJECT", str);
                intent.putExtra("android.intent.extra.TEXT", body);
                intent.putExtra("android.intent.extra.STREAM", logAttachmentUri);
                intent.setClipData(ClipData.newUri(contextRequireContext.getContentResolver(), this.FEEDBACK_LOG_FILE_NAME, logAttachmentUri));
                intent.addFlags(1);
            }
            if (intent.resolveActivity(packageManager) != null) {
                startActivity(intent);
                return;
            }
            if (logAttachmentUri != null) {
                Toast.makeText(contextRequireContext, getString(R.string.settings_feedback_attachment_fallback), 0).show();
                if (app.getMode() == FeedbackTargetMode.EMAIL) {
                    Intent intent3 = new Intent("android.intent.action.SENDTO", Uri.parse(MailTo.MAILTO_SCHEME + this.FEEDBACK_EMAIL + "?subject=" + Uri.encode(str) + "&body=" + Uri.encode(body)));
                    intent3.setClassName(app.getPackageName(), app.getActivityName());
                    startActivity(intent3);
                    return;
                }
                Intent intent4 = new Intent("android.intent.action.SEND");
                intent4.setClassName(app.getPackageName(), app.getActivityName());
                intent4.setType("text/plain");
                intent4.putExtra("android.intent.extra.TEXT", body);
                if (intent4.resolveActivity(packageManager) != null) {
                    startActivity(intent4);
                    return;
                }
            }
            Toast.makeText(contextRequireContext, getString(R.string.settings_email_app_not_found), 0).show();
        } catch (ActivityNotFoundException e) {
            Log.w(this.TAG_FEEDBACK, "Secilen geri bildirim uygulamasi acilamadi: " + app.getPackageName(), e);
        }
    }

    private final String buildFeedbackBody() {
        String string = getString(R.string.settings_feedback_body_template, getAppVersion(), Build.MANUFACTURER, Build.MODEL, Build.VERSION.RELEASE);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Uri createFeedbackLogAttachmentUri(Context context) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            SettingsFragment settingsFragment = this;
            File file = new File(context.getCacheDir(), this.FEEDBACK_LOG_DIR);
            file.mkdirs();
            File file2 = new File(file, this.FEEDBACK_LOG_FILE_NAME);
            FilesKt.writeText$default(file2, buildFeedbackLogContents(context), null, 2, null);
            objM11376constructorimpl = Result.m11376constructorimpl(FileProvider.getUriForFile(context, "com.gunes.tv.fileprovider", file2));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.e(this.TAG_FEEDBACK, "Geri bildirim log dosyasi hazirlanamadi.", thM11379exceptionOrNullimpl);
        }
        return (Uri) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final String buildFeedbackLogContents(Context context) {
        String string;
        String str = DateFormat.getDateTimeInstance(2, 2).format(new Date());
        Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        if (locale == null || (string = locale.toLanguageTag()) == null) {
            string = getString(R.string.common_unknown);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        }
        String lastCrashReport = AppCrashReporter.INSTANCE.readLastCrashReport(context);
        StringBuilder sb = new StringBuilder();
        sb.append("Generated At: " + str);
        sb.append('\n');
        sb.append("Package: " + context.getPackageName());
        sb.append('\n');
        sb.append("App Version: " + getAppVersion());
        sb.append('\n');
        sb.append("Device: " + Build.MANUFACTURER + " " + Build.MODEL);
        sb.append('\n');
        sb.append("Android: " + Build.VERSION.RELEASE + " (SDK " + Build.VERSION.SDK_INT + ")");
        sb.append('\n');
        StringBuilder sb2 = new StringBuilder("Locale: ");
        sb2.append(string);
        sb.append(sb2.toString());
        sb.append('\n');
        sb.append("Process ID: " + Process.myPid());
        sb.append("\n\n");
        String str2 = lastCrashReport;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            sb.append("Last Captured Crash\n===================\n");
            sb.append(lastCrashReport);
            sb.append("\n\n");
        }
        sb.append("Recent Logcat\n=============\n");
        sb.append(collectRecentLogcat());
        sb.append('\n');
        return sb.toString();
    }

    private final String collectRecentLogcat() {
        Object next;
        String strTakeLast;
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{runLogcatCommand(CollectionsKt.listOf((Object[]) new String[]{"logcat", "-d", "-v", "threadtime", "--pid=" + Process.myPid(), "-t", String.valueOf(this.FEEDBACK_LOGCAT_LINE_COUNT)})), runLogcatCommand(CollectionsKt.listOf((Object[]) new String[]{"logcat", "-d", "-v", "threadtime", "-t", String.valueOf(this.FEEDBACK_LOGCAT_LINE_COUNT / 2)}))}).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (StringsKt.isBlank((String) next));
        String str = (String) next;
        return (str == null || (strTakeLast = StringsKt.takeLast(str, this.FEEDBACK_LOG_CHAR_LIMIT)) == null) ? "Log kaydi okunamadi." : strTakeLast;
    }

    private final String runLogcatCommand(List<String> command) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            SettingsFragment settingsFragment = this;
            Process processStart = new ProcessBuilder(command).redirectErrorStream(true).start();
            InputStream inputStream = processStart.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
                if (!processStart.waitFor(5L, TimeUnit.SECONDS)) {
                    processStart.destroyForcibly();
                }
                objM11376constructorimpl = Result.m11376constructorimpl(StringsKt.trim((CharSequence) text).toString());
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(this.TAG_FEEDBACK, "Logcat komutu calistirilamadi: " + CollectionsKt.joinToString$default(command, " ", null, null, 0, null, null, 62, null), thM11379exceptionOrNullimpl);
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        return (String) objM11376constructorimpl;
    }

    static /* synthetic */ void setupSubscriptionButton$default(SettingsFragment settingsFragment, Button button, Button button2, Button button3, Button button4, int i, Object obj) {
        if ((i & 8) != 0) {
            button4 = null;
        }
        settingsFragment.setupSubscriptionButton(button, button2, button3, button4);
    }

    private final void setupSubscriptionButton(final Button btnSubscribeRemoveAds, final Button btnSubscribeRemoveAdsYearly, final Button btnEarlyAccess, final Button btnSendEmailFeedback) {
        final Context context;
        if (btnSubscribeRemoveAds == null || (context = getContext()) == null) {
            return;
        }
        final BillingManager companion = BillingManager.INSTANCE.getInstance(context);
        setupSubscriptionButton$updateUi(btnSubscribeRemoveAds, this, btnSubscribeRemoveAdsYearly, btnEarlyAccess, btnSendEmailFeedback, companion, context, BillingManager.INSTANCE.isSubscribed(context));
        companion.checkSubscriptionStatus(new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda38
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.setupSubscriptionButton$lambda$6(this.f$0, btnSubscribeRemoveAds, btnSubscribeRemoveAdsYearly, btnEarlyAccess, btnSendEmailFeedback, companion, context, ((Boolean) obj).booleanValue());
            }
        });
    }

    private static final void setupSubscriptionButton$updateUi(final Button button, final SettingsFragment settingsFragment, final Button button2, final Button button3, final Button button4, final BillingManager billingManager, final Context context, boolean z) {
        if (z) {
            button.setText(settingsFragment.getString(R.string.settings_subscription_active));
            button.setNextFocusDownId(R.id.btn_early_access);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda54
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsFragment.setupSubscriptionButton$updateUi$lambda$0(this.f$0, view);
                }
            });
            if (button2 != null) {
                button2.setVisibility(8);
            }
            if (button3 != null) {
                button3.setVisibility(0);
            }
            if (button3 != null) {
                button3.setNextFocusUpId(R.id.btn_subscribe_remove_ads);
            }
            if (button4 != null) {
                button4.setNextFocusUpId(R.id.btn_early_access);
            }
            if (button3 != null) {
                button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda65
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f$0.showEarlyAccessDialog();
                    }
                });
                return;
            }
            return;
        }
        if (button3 != null) {
            button3.setVisibility(8);
        }
        if (button2 != null) {
            button2.setVisibility(0);
        }
        button.setNextFocusDownId(R.id.btn_subscribe_remove_ads_yearly);
        if (button2 != null) {
            button2.setNextFocusUpId(R.id.btn_subscribe_remove_ads);
        }
        if (button2 != null) {
            button2.setNextFocusDownId(R.id.btn_send_email_feedback);
        }
        if (button4 != null) {
            button4.setNextFocusUpId(R.id.btn_subscribe_remove_ads_yearly);
        }
        final String string = settingsFragment.getString(R.string.settings_remove_ads_monthly);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        final String string2 = settingsFragment.getString(R.string.settings_remove_ads_yearly);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        button.setText(string);
        if (button2 != null) {
            button2.setText(string2);
        }
        BillingManager.queryAllSubscriptionPlans$default(billingManager, false, new Function1() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda73
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SettingsFragment.setupSubscriptionButton$updateUi$lambda$2(this.f$0, button, string, button2, string2, (BillingManager.SubscriptionPlansInfo) obj);
            }
        }, 1, null);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda74
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsFragment.setupSubscriptionButton$updateUi$lambda$4(this.f$0, billingManager, context, button, button2, button3, button4, view);
            }
        });
        if (button2 != null) {
            button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda75
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsFragment.setupSubscriptionButton$updateUi$lambda$5(this.f$0, billingManager, context, button, button2, button3, button4, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSubscriptionButton$updateUi$lambda$0(SettingsFragment settingsFragment, View view) {
        BillingManager.Companion companion = BillingManager.INSTANCE;
        Context contextRequireContext = settingsFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        companion.openGooglePlaySubscriptions(contextRequireContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSubscriptionButton$updateUi$lambda$2(SettingsFragment settingsFragment, Button button, String str, Button button2, String str2, BillingManager.SubscriptionPlansInfo plans) {
        String str3;
        String str4;
        Intrinsics.checkNotNullParameter(plans, "plans");
        if (!settingsFragment.isAdded()) {
            return Unit.INSTANCE;
        }
        String monthlyFormattedPrice = plans.getMonthlyFormattedPrice();
        if (monthlyFormattedPrice != null && !StringsKt.isBlank(monthlyFormattedPrice)) {
            str3 = str + " (" + plans.getMonthlyFormattedPrice() + ")";
        } else {
            str3 = str;
        }
        button.setText(str3);
        if (button2 != null) {
            String yearlyFormattedPrice = plans.getYearlyFormattedPrice();
            if (yearlyFormattedPrice != null && !StringsKt.isBlank(yearlyFormattedPrice)) {
                str4 = str2 + " (" + plans.getYearlyFormattedPrice() + ")";
            } else {
                str4 = str2;
            }
            button2.setText(str4);
        }
        return Unit.INSTANCE;
    }

    private static final void setupSubscriptionButton$updateUi$startPlan(final SettingsFragment settingsFragment, final BillingManager billingManager, final Context context, final Button button, final Button button2, final Button button3, final Button button4, BillingManager.SubscriptionPlan subscriptionPlan) {
        final FragmentActivity activity = settingsFragment.getActivity();
        if (activity == null) {
            return;
        }
        billingManager.launchSubscriptionFlow(activity, subscriptionPlan, new Function2() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda29
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return SettingsFragment.setupSubscriptionButton$updateUi$startPlan$lambda$3(context, activity, button, settingsFragment, button2, button3, button4, billingManager, ((Boolean) obj).booleanValue(), (String) obj2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSubscriptionButton$updateUi$startPlan$lambda$3(Context context, FragmentActivity fragmentActivity, Button button, SettingsFragment settingsFragment, Button button2, Button button3, Button button4, BillingManager billingManager, boolean z, String str) {
        if (str != null) {
            Toast.makeText(context, str, 1).show();
        }
        if (z) {
            setupSubscriptionButton$updateUi(button, settingsFragment, button2, button3, button4, billingManager, context, true);
            MainActivity mainActivity = fragmentActivity instanceof MainActivity ? (MainActivity) fragmentActivity : null;
            if (mainActivity != null) {
                mainActivity.setAdsDisabled$app_release(true);
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSubscriptionButton$updateUi$lambda$4(SettingsFragment settingsFragment, BillingManager billingManager, Context context, Button button, Button button2, Button button3, Button button4, View view) {
        setupSubscriptionButton$updateUi$startPlan(settingsFragment, billingManager, context, button, button2, button3, button4, BillingManager.SubscriptionPlan.MONTHLY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSubscriptionButton$updateUi$lambda$5(SettingsFragment settingsFragment, BillingManager billingManager, Context context, Button button, Button button2, Button button3, Button button4, View view) {
        setupSubscriptionButton$updateUi$startPlan(settingsFragment, billingManager, context, button, button2, button3, button4, BillingManager.SubscriptionPlan.YEARLY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSubscriptionButton$lambda$6(SettingsFragment settingsFragment, Button button, Button button2, Button button3, Button button4, BillingManager billingManager, Context context, boolean z) {
        if (settingsFragment.isAdded()) {
            setupSubscriptionButton$updateUi(button, settingsFragment, button2, button3, button4, billingManager, context, z);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showEarlyAccessDialog() {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_early_access, (ViewGroup) null);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        Button button = (Button) viewInflate.findViewById(R.id.btn_step_join_group);
        Button button2 = (Button) viewInflate.findViewById(R.id.btn_step_join_playstore);
        Button button3 = (Button) viewInflate.findViewById(R.id.btn_dialog_close);
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda40
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.openExternalUrl("https://groups.google.com/g/gunestv-beta");
                }
            });
        }
        if (button2 != null) {
            button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda41
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsFragment.showEarlyAccessDialog$lambda$1(this.f$0, context, view);
                }
            });
        }
        if (button3 != null) {
            button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SettingsFragment$$ExternalSyntheticLambda42
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    alertDialogCreate.dismiss();
                }
            });
        }
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showEarlyAccessDialog$lambda$1(SettingsFragment settingsFragment, Context context, View view) {
        settingsFragment.openExternalUrl("https://play.google.com/apps/testing/" + context.getPackageName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void openExternalUrl(String url) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(url)));
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(context, url, 1).show();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        hideBackupProgress();
        super.onDestroyView();
    }

    /* JADX INFO: compiled from: SettingsFragment.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/gunes/tv/SettingsFragment$Companion;", "", "<init>", "()V", "ARG_RESTORE_BACKUP_URI", "", "newInstance", "Lcom/gunes/tv/SettingsFragment;", "restoreBackupUri", "Landroid/net/Uri;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ SettingsFragment newInstance$default(Companion companion, Uri uri, int i, Object obj) {
            if ((i & 1) != 0) {
                uri = null;
            }
            return companion.newInstance(uri);
        }

        public final SettingsFragment newInstance(Uri restoreBackupUri) {
            SettingsFragment settingsFragment = new SettingsFragment();
            if (restoreBackupUri != null) {
                Bundle bundle = new Bundle();
                bundle.putParcelable(SettingsFragment.ARG_RESTORE_BACKUP_URI, restoreBackupUri);
                settingsFragment.setArguments(bundle);
            }
            return settingsFragment;
        }
    }
}
