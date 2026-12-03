.class public final Lcom/gunes/tv/SettingsFragment;
.super Landroidx/fragment/app/Fragment;
.source "SettingsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SettingsFragment$Companion;,
        Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;,
        Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;,
        Lcom/gunes/tv/SettingsFragment$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSettingsFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsFragment.kt\ncom/gunes/tv/SettingsFragment\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 6 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,2200:1\n1#2:2201\n1#2:2248\n1#2:2261\n1563#3:2202\n1634#3,3:2203\n1761#3,3:2208\n1869#3,2:2211\n1869#3,2:2213\n1563#3:2218\n1634#3,3:2219\n1869#3,2:2224\n1878#3,3:2226\n1878#3,3:2229\n1563#3:2232\n1634#3,3:2233\n1617#3,9:2238\n1869#3:2247\n1870#3:2249\n1626#3:2250\n1617#3,9:2251\n1869#3:2260\n1870#3:2262\n1626#3:2263\n1669#3,8:2264\n1056#3:2272\n295#3,2:2273\n1740#3,3:2275\n1869#3,2:2278\n37#4,2:2206\n37#4,2:2222\n37#4,2:2236\n3919#5:2215\n4434#5,2:2216\n504#6,7:2280\n*S KotlinDebug\n*F\n+ 1 SettingsFragment.kt\ncom/gunes/tv/SettingsFragment\n*L\n1794#1:2248\n1814#1:2261\n580#1:2202\n580#1:2203,3\n630#1:2208,3\n947#1:2211,2\n1002#1:2213,2\n1155#1:2218\n1155#1:2219,3\n1381#1:2224,2\n1499#1:2226,3\n1523#1:2229,3\n1772#1:2232\n1772#1:2233,3\n1794#1:2238,9\n1794#1:2247\n1794#1:2249\n1794#1:2250\n1814#1:2251,9\n1814#1:2260\n1814#1:2262\n1814#1:2263\n1831#1:2264,8\n1832#1:2272\n2032#1:2273,2\n991#1:2275,3\n998#1:2278,2\n580#1:2206,2\n1171#1:2222,2\n1772#1:2236,2\n1040#1:2215\n1040#1:2216,2\n1020#1:2280,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00fa\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0015*\u0002\u0098\u0001\u0008\u0007\u0018\u0000 \u00ba\u00012\u00020\u0001:\u0006\u00b8\u0001\u00b9\u0001\u00ba\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J&\u00100\u001a\u0004\u0018\u0001012\u0006\u00102\u001a\u0002032\u0008\u00104\u001a\u0004\u0018\u0001052\u0008\u00106\u001a\u0004\u0018\u000107H\u0016J\u001a\u00108\u001a\u0002092\u0006\u0010:\u001a\u0002012\u0008\u00106\u001a\u0004\u0018\u000107H\u0017J\u0008\u0010;\u001a\u000209H\u0002J\u0008\u0010<\u001a\u000209H\u0002J\u0008\u0010=\u001a\u000209H\u0002J\u0008\u0010>\u001a\u000209H\u0002J\u0008\u0010?\u001a\u000209H\u0002J\u0010\u0010@\u001a\u0002092\u0006\u0010A\u001a\u00020\u0010H\u0002J\u0008\u0010B\u001a\u000209H\u0002J\u0008\u0010C\u001a\u000209H\u0002J\u0008\u0010D\u001a\u000209H\u0002J\u0008\u0010E\u001a\u000209H\u0002J\u0008\u0010F\u001a\u000209H\u0002J\u0008\u0010G\u001a\u000209H\u0002J\"\u0010H\u001a\u0002092\u000c\u0010I\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\n\u0008\u0002\u0010J\u001a\u0004\u0018\u00010\u0010H\u0002J\u0008\u0010K\u001a\u000209H\u0002J\u0008\u0010L\u001a\u000209H\u0002J\u0010\u0010M\u001a\u00020\u00102\u0006\u0010N\u001a\u00020OH\u0002J\u0008\u0010P\u001a\u00020QH\u0002J\u0008\u0010R\u001a\u00020QH\u0002J\u0008\u0010S\u001a\u00020QH\u0002J\u0010\u0010T\u001a\u00020Q2\u0006\u0010U\u001a\u00020VH\u0002J\u0016\u0010W\u001a\u0008\u0012\u0004\u0012\u00020X0\u001d2\u0006\u0010U\u001a\u00020VH\u0002J\u0010\u0010Y\u001a\u00020Q2\u0006\u0010Z\u001a\u00020XH\u0002J6\u0010[\u001a\u0002092\u0006\u0010\\\u001a\u00020]2\u000c\u0010I\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\n\u0008\u0002\u0010^\u001a\u0004\u0018\u00010O2\n\u0008\u0002\u0010J\u001a\u0004\u0018\u00010\u0010H\u0002J\u0010\u0010_\u001a\u0002092\u0006\u0010N\u001a\u00020OH\u0002J&\u0010`\u001a\u0002092\u0006\u0010a\u001a\u00020Q2\u0014\u0010b\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0010\u0012\u0004\u0012\u0002090cH\u0002J\u000e\u0010d\u001a\u0002092\u0006\u0010\\\u001a\u00020]J\u0010\u0010e\u001a\u0002092\u0006\u0010\\\u001a\u00020]H\u0002J&\u0010f\u001a\u0002092\u0006\u0010\\\u001a\u00020]2\u000c\u0010I\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\u0006\u0010g\u001a\u00020QH\u0002J4\u0010h\u001a\u0002092\u0006\u0010\\\u001a\u00020]2\u000c\u0010I\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\u0008\u0008\u0002\u0010i\u001a\u00020j2\n\u0008\u0002\u0010J\u001a\u0004\u0018\u00010\u0010H\u0002J\u0010\u0010k\u001a\u00020\u00102\u0006\u0010l\u001a\u00020mH\u0002JH\u0010n\u001a\u0002092\u0006\u0010o\u001a\u00020\u00102\u0006\u0010p\u001a\u00020\u00102\u0006\u0010q\u001a\u00020\u00102\u000c\u0010r\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\u0018\u0010s\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020(0\'\u0012\u0004\u0012\u0002090cH\u0002J\u001c\u0010t\u001a\u0008\u0012\u0004\u0012\u00020(0\u001d2\u000c\u0010I\u001a\u0008\u0012\u0004\u0012\u00020(0\'H\u0002J\u0010\u0010u\u001a\u00020\u001a2\u0006\u0010v\u001a\u00020(H\u0002J\u0010\u0010w\u001a\u00020\u001a2\u0006\u0010v\u001a\u00020(H\u0002J\u0010\u0010x\u001a\u0002092\u0006\u0010y\u001a\u00020zH\u0002J\u0008\u0010{\u001a\u000209H\u0002J\u0010\u0010|\u001a\u0002092\u0006\u0010p\u001a\u00020\u0010H\u0002J\u0008\u0010}\u001a\u000209H\u0002J\u0011\u0010~\u001a\u0002092\u0007\u0010\u007f\u001a\u00030\u0080\u0001H\u0002J\t\u0010\u0081\u0001\u001a\u000209H\u0002J\u0013\u0010\u0082\u0001\u001a\u0002092\u0008\u0010\u0083\u0001\u001a\u00030\u0084\u0001H\u0002J)\u0010\u0085\u0001\u001a\u00030\u0086\u00012\u0008\u0010\u0087\u0001\u001a\u00030\u0088\u00012\u0013\u0010\u0089\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u001a\u0012\u0004\u0012\u0002090cH\u0002J\u0013\u0010\u008a\u0001\u001a\u00020\u001a2\u0008\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J\t\u0010\u008d\u0001\u001a\u000209H\u0002J\u001c\u0010\u008e\u0001\u001a\u0002092\u0007\u0010\u008f\u0001\u001a\u00020\u001a2\u0008\u0010\u0090\u0001\u001a\u00030\u0091\u0001H\u0002J\u0012\u0010\u0092\u0001\u001a\u0002092\u0007\u0010\u0093\u0001\u001a\u00020\u001aH\u0002J\u0018\u0010\u0094\u0001\u001a\u0002092\u0007\u0010\u0095\u0001\u001a\u00020QH\u0001\u00a2\u0006\u0003\u0008\u0096\u0001J\u000f\u0010\u009a\u0001\u001a\u000209H\u0001\u00a2\u0006\u0003\u0008\u009b\u0001J\t\u0010\u009c\u0001\u001a\u000209H\u0002J\t\u0010\u009d\u0001\u001a\u000209H\u0002J\t\u0010\u009e\u0001\u001a\u00020\u0010H\u0002J\t\u0010\u009f\u0001\u001a\u000209H\u0002J\u0016\u0010\u00a0\u0001\u001a\u0002092\u000b\u0008\u0002\u0010\u00a1\u0001\u001a\u0004\u0018\u00010]H\u0002J&\u0010\u00a2\u0001\u001a\u0002092\u0007\u0010\u00a3\u0001\u001a\u00020\u00102\u0007\u0010\u00a4\u0001\u001a\u00020\u00102\t\u0010\u00a1\u0001\u001a\u0004\u0018\u00010]H\u0002J\u0010\u0010\u00a5\u0001\u001a\t\u0012\u0005\u0012\u00030\u00a6\u00010\u001dH\u0002J0\u0010\u00a7\u0001\u001a\u0002092\u0008\u0010\u00a8\u0001\u001a\u00030\u00a6\u00012\u0007\u0010\u00a3\u0001\u001a\u00020\u00102\u0007\u0010\u00a4\u0001\u001a\u00020\u00102\t\u0010\u00a1\u0001\u001a\u0004\u0018\u00010]H\u0002J\t\u0010\u00a9\u0001\u001a\u00020\u0010H\u0002J\u0015\u0010\u00aa\u0001\u001a\u0004\u0018\u00010]2\u0008\u0010\u0087\u0001\u001a\u00030\u0088\u0001H\u0002J\u0013\u0010\u00ab\u0001\u001a\u00020\u00102\u0008\u0010\u0087\u0001\u001a\u00030\u0088\u0001H\u0002J\t\u0010\u00ac\u0001\u001a\u00020\u0010H\u0002J\u0018\u0010\u00ad\u0001\u001a\u00020\u00102\r\u0010\u00ae\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u001dH\u0002J7\u0010\u00af\u0001\u001a\u0002092\t\u0010\u00b0\u0001\u001a\u0004\u0018\u00010\u00072\t\u0010\u00b1\u0001\u001a\u0004\u0018\u00010\u00072\t\u0010\u00b2\u0001\u001a\u0004\u0018\u00010\u00072\u000b\u0008\u0002\u0010\u00b3\u0001\u001a\u0004\u0018\u00010\u0007H\u0002J\t\u0010\u00b4\u0001\u001a\u000209H\u0002J\u0012\u0010\u00b5\u0001\u001a\u0002092\u0007\u0010\u00b6\u0001\u001a\u00020\u0010H\u0002J\t\u0010\u00b7\u0001\u001a\u000209H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0010X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u001e\u001a\u00020\u001f8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\"\u0010#\u001a\u0004\u0008 \u0010!R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010&\u001a\u0008\u0012\u0004\u0012\u00020(0\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010*\u001a\u0010\u0012\u000c\u0012\n ,*\u0004\u0018\u00010\u00100\u00100+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010-\u001a\u001c\u0012\u0018\u0012\u0016\u0012\u0004\u0012\u00020\u0010 ,*\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010.0.0+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010/\u001a\u0010\u0012\u000c\u0012\n ,*\u0004\u0018\u00010\u00100\u00100+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u0097\u0001\u001a\u00030\u0098\u0001X\u0082\u0004\u00a2\u0006\u0005\n\u0003\u0010\u0099\u0001\u00a8\u0006\u00bb\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/SettingsFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "vpnSwitch",
        "Lcom/google/android/material/switchmaterial/SwitchMaterial;",
        "btnLanguageSelect",
        "Landroid/widget/Button;",
        "btnThemeSelect",
        "btnKeyboardSelect",
        "btnAdvancedColorCustomize",
        "btnHomeSectionsConfig",
        "btnBackupExport",
        "btnBackupImport",
        "btnWifiTransfer",
        "THEME_KEY",
        "",
        "PREFS_NAME",
        "TAG_VPN",
        "TAG_FEEDBACK",
        "USAGE_GUIDE_REMOTE_URL",
        "USAGE_GUIDE_FALLBACK_ASSET_URL",
        "FEEDBACK_EMAIL",
        "FEEDBACK_LOG_DIR",
        "FEEDBACK_LOG_FILE_NAME",
        "FEEDBACK_LOGCAT_LINE_COUNT",
        "",
        "FEEDBACK_LOG_CHAR_LIMIT",
        "FEEDBACK_SHARE_PACKAGES",
        "",
        "backupManager",
        "Lcom/gunes/tv/AppBackupManager;",
        "getBackupManager",
        "()Lcom/gunes/tv/AppBackupManager;",
        "backupManager$delegate",
        "Lkotlin/Lazy;",
        "backupProgressDialog",
        "Landroidx/appcompat/app/AlertDialog;",
        "pendingExportSections",
        "",
        "Lcom/gunes/tv/BackupSection;",
        "pendingExportPassword",
        "exportBackupLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "kotlin.jvm.PlatformType",
        "importBackupLauncher",
        "",
        "importBackupGetContentLauncher",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewCreated",
        "",
        "view",
        "showDnsTestWebView",
        "showSpeedTestDialog",
        "showUsageGuideWebView",
        "setupLanguageSelection",
        "showLanguageDialog",
        "updateLanguageButtonText",
        "languageTag",
        "setupThemeSelection",
        "setupKeyboardSelection",
        "showKeyboardTypeDialog",
        "updateKeyboardButtonText",
        "setupAdvancedColorCustomization",
        "setupBackupActions",
        "launchBackupExport",
        "sections",
        "password",
        "launchBackupImport",
        "showLocalBackupImportPicker",
        "buildLocalBackupListLabel",
        "file",
        "Ljava/io/File;",
        "supportsCreateDocumentPicker",
        "",
        "supportsOpenDocumentPicker",
        "supportsGetContentPicker",
        "canLaunchDocumentIntent",
        "intent",
        "Landroid/content/Intent;",
        "queryIntentActivitiesCompat",
        "Landroid/content/pm/ResolveInfo;",
        "isBrokenTvDocumentsStub",
        "resolveInfo",
        "exportBackup",
        "uri",
        "Landroid/net/Uri;",
        "localBackupFile",
        "shareBackupFile",
        "showBackupPasswordDialog",
        "isExport",
        "onPasswordEntered",
        "Lkotlin/Function1;",
        "startImportFromUri",
        "prepareBackupImport",
        "confirmBackupImport",
        "isPasswordProtected",
        "importBackup",
        "restoreMode",
        "Lcom/gunes/tv/RestoreMode;",
        "buildBackupPreviewMessage",
        "preview",
        "Lcom/gunes/tv/BackupPreviewResult;",
        "showBackupSectionPicker",
        "title",
        "message",
        "confirmLabel",
        "availableSections",
        "onConfirm",
        "sectionsInDisplayOrder",
        "getBackupSectionTitleRes",
        "section",
        "getBackupSectionDescriptionRes",
        "showImportCompletedDialog",
        "result",
        "Lcom/gunes/tv/BackupImportResult;",
        "restartApplication",
        "showBackupProgress",
        "hideBackupProgress",
        "showBackupError",
        "error",
        "",
        "showAdvancedColorCustomizationList",
        "showSingleColorEditor",
        "setting",
        "Lcom/gunes/tv/AppColorSetting;",
        "createPresetColorGrid",
        "Landroid/widget/GridLayout;",
        "context",
        "Landroid/content/Context;",
        "onColorPicked",
        "dp",
        "value",
        "",
        "showResetAllCustomColorsDialog",
        "showThemeDialog",
        "currentMode",
        "sharedPrefs",
        "Landroid/content/SharedPreferences;",
        "updateThemeButtonText",
        "mode",
        "updateVpnSwitchState",
        "isActivated",
        "updateVpnSwitchState$app_release",
        "vpnSwitchListener",
        "com/gunes/tv/SettingsFragment$vpnSwitchListener$1",
        "Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;",
        "setupVpnSwitch",
        "setupVpnSwitch$app_release",
        "showInstallDialog",
        "showVpnCompatibilityDialog",
        "getAppVersion",
        "sendEmailFeedback",
        "openFeedbackEmailComposer",
        "logAttachmentUri",
        "showFeedbackEmailAppPicker",
        "subject",
        "body",
        "getFeedbackTargetApps",
        "Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;",
        "launchFeedbackTargetApp",
        "app",
        "buildFeedbackBody",
        "createFeedbackLogAttachmentUri",
        "buildFeedbackLogContents",
        "collectRecentLogcat",
        "runLogcatCommand",
        "command",
        "setupSubscriptionButton",
        "btnSubscribeRemoveAds",
        "btnSubscribeRemoveAdsYearly",
        "btnEarlyAccess",
        "btnSendEmailFeedback",
        "showEarlyAccessDialog",
        "openExternalUrl",
        "url",
        "onDestroyView",
        "FeedbackTargetMode",
        "FeedbackTargetApp",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final ARG_RESTORE_BACKUP_URI:Ljava/lang/String; = "arg_restore_backup_uri"

.field public static final Companion:Lcom/gunes/tv/SettingsFragment$Companion;


# instance fields
.field private final FEEDBACK_EMAIL:Ljava/lang/String;

.field private final FEEDBACK_LOGCAT_LINE_COUNT:I

.field private final FEEDBACK_LOG_CHAR_LIMIT:I

.field private final FEEDBACK_LOG_DIR:Ljava/lang/String;

.field private final FEEDBACK_LOG_FILE_NAME:Ljava/lang/String;

.field private final FEEDBACK_SHARE_PACKAGES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final PREFS_NAME:Ljava/lang/String;

.field private final TAG_FEEDBACK:Ljava/lang/String;

.field private final TAG_VPN:Ljava/lang/String;

.field private final THEME_KEY:Ljava/lang/String;

.field private final USAGE_GUIDE_FALLBACK_ASSET_URL:Ljava/lang/String;

.field private final USAGE_GUIDE_REMOTE_URL:Ljava/lang/String;

.field private final backupManager$delegate:Lkotlin/Lazy;

.field private backupProgressDialog:Landroidx/appcompat/app/AlertDialog;

.field private btnAdvancedColorCustomize:Landroid/widget/Button;

.field private btnBackupExport:Landroid/widget/Button;

.field private btnBackupImport:Landroid/widget/Button;

.field private btnHomeSectionsConfig:Landroid/widget/Button;

.field private btnKeyboardSelect:Landroid/widget/Button;

.field private btnLanguageSelect:Landroid/widget/Button;

.field private btnThemeSelect:Landroid/widget/Button;

.field private btnWifiTransfer:Landroid/widget/Button;

.field private final exportBackupLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final importBackupGetContentLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final importBackupLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pendingExportPassword:Ljava/lang/String;

.field private pendingExportSections:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation
.end field

.field private vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

.field private final vpnSwitchListener:Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;


# direct methods
.method public static synthetic $r8$lambda$-9IaVQteZ1OLiBTPdaWNNoEoVng(Ljava/util/List;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->showAdvancedColorCustomizationList$lambda$1(Ljava/util/List;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2utEg9VDVqFONZYI9Uz8y8Yrouo(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupLanguageSelection$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6pVhoblnM3tus884RtRePusOK5o(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupBackupActions$lambda$0$0(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7S8H-G2mdWoUNXV3SN_HbO1jIS4(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupBackupActions$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8iryarG6C5ctZNagGU2zNhxNT68(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker$lambda$6$0(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$92k_EQ9q-3oseIRL8jJp-0CzhuQ(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$24(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ABAu6z6qTKtqtyO6e1wID0cfmbE(Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;ZLjava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$startPlan$lambda$3(Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;ZLjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$B-3dPSm_uvVUJZv4PiHiRZn33vI(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$4(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BCTqxW32HO1vjPGI8eQZjNChbwk(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Cxelz-YXWuf0fY-sIXUAwDtDUu8(Lkotlin/jvm/internal/Ref$IntRef;ZLcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/SettingsFragment;->confirmBackupImport$lambda$2(Lkotlin/jvm/internal/Ref$IntRef;ZLcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$G39G3zq9mqoEvtq_-rF_hNUXnkQ(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->setupThemeSelection$lambda$0(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GW9T3ZIxbSM3tBnIZcWqlxefTeI(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupSection;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->confirmBackupImport$lambda$0(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupSection;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GkPZkfvxRyEkC5w9qcmYA2rh5pc(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showEarlyAccessDialog$lambda$2(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HGk7zc7dqgHETQtwcnEjAWfJOcs(ILandroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->createPresetColorGrid$lambda$0$1$0$2(ILandroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$HU-nrq6gACYud8F82B9ThmBFjkk(Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$24$0(Lcom/gunes/tv/SettingsFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Jen8UYQGOdUKx_PHF0COWzBLnUg(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupBackupActions$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KJ5LpDRkFOVX2jwhtlg7JBqGwdo(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->importBackupGetContentLauncher$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$L1ftIehm4HcGFwhRwe2nhnhaRZw(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$lambda$2(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$M9T11oaWvjHarDDu_KMakJNZ4mo(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->sendEmailFeedback$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$MPt0d3PA69nvJEzAfzYZaBIdzNk(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$9(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MiYDQ8iIWcy8-3ub34eModA1Lao(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$15(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N9uN5Xkl8xNsFzG9QMH-hfVk17A(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$10(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NFQGSKJ0FmzLoNwfrKipIBuDbAE(Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroidx/appcompat/app/AlertDialog;Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker$lambda$8$0(Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroidx/appcompat/app/AlertDialog;Lkotlin/jvm/functions/Function1;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NlkgRVNFgmMDHEtvNqh75mpafaQ(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$3(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$O5W_7YZ64Ye7S4cK4u3nMEhnYCU(Landroid/widget/Button;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$25$0(Landroid/widget/Button;)V

    return-void
.end method

.method public static synthetic $r8$lambda$O9329DqPS_7-0FNFaqxkkz4k8jI(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/SettingsFragment;->showFeedbackEmailAppPicker$lambda$1(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$OEDuIxuZYe0y8DAqjdGADLJVf6E(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showUsageGuideWebView$lambda$3(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ONPtOO7Tj-3w4sQCCCZjNsvcuN8(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$lambda$5(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PI0VMJqZzyqo_533gnvMAlaksB0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$13(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PZZ6gxzxIvUYPLB7ZYX1k4afpVc(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$lambda$6(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PiSa5ntt76ejgVECQeiOjLTa5Cc(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QxNc1_84o5ZFEfhAE3mfenKBJqw(Lkotlin/jvm/functions/Function1;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->createPresetColorGrid$lambda$0$1$0$1(Lkotlin/jvm/functions/Function1;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R-zyoD138Ew5hN4zEPXEaGmjbqY(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->setupBackupActions$lambda$0$0$0(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SLsjoVS04bKw6xGzW3Gowxn2Rw8(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->confirmBackupImport$lambda$2$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TtnaM3q6xg1z3MPVnNLfa9IDTaM(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showEarlyAccessDialog$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UT7ssdaEUu2dAVxFwriorx7Dp9g(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showImportCompletedDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Uv_CVCFSOKAxmtImfu6Wracv9gc(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$12(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WXjm0oxRXau_Ssnnr-wCUMslkDc(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WoCrjtM-qzwJhOrTF5gDBWoQBJ0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XD8SslFNOg-C1LH_M50CfIChf2Q(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$9(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Y96yaXbDit2_AeKQJevPW-ajUWY(Lcom/gunes/tv/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$14(Lcom/gunes/tv/MainActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YVMzWupk3F87dV1Oyxz7ISF7EKA(Landroid/widget/Button;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$25(Landroid/widget/Button;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZOQxb1LKKzLWQwiym9mbEUMm3Oo(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupAdvancedColorCustomization$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Zzmp8KCGBYA5k27OpMZMWXf4U0g(Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$22(Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aGbfNj9A77kAb156tLkbgAn2V2A(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->confirmBackupImport$lambda$1(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$aLxliWlDA0VFO15b8Fd9HnHaGkw(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SettingsFragment;->backupManager_delegate$lambda$0(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bOnSmXdQ05k0QX_DW7hiEqRLnz4(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showInstallDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$cWA44khpBv8OoBK1QcbQT5h4mHg(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showEarlyAccessDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dPeRvKj0R2_3AjBRu2zy96Br3q8([Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->showLanguageDialog$lambda$1([Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$e2PqGdbICmPqWXprc0yTobuIcDM(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showResetAllCustomColorsDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$elU7yGSDbTDltQUs29SeFxkaHfM(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->setupKeyboardSelection$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$f9IQmYq50UZlak7emdheBA8Ewms(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;I)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$8(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fTerpIZ8r3rEmu809SzQfEG5m-I(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showUsageGuideWebView$lambda$4(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ftqejZ_sl9Ol66LHYyFW_cPxCAk(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$5(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gVW4PgBQsO9gROVF3HLJEEiklAU(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->showThemeDialog$lambda$0(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$iqd9_0Nkq8cF5TbAyWDJ8FqFnG8(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->exportBackupLauncher$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kVGNbZPcDNzjZT-3yWTvSwejEAs(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$23(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lX6PsUNS_8Zi4vaf1nZpWIs1aAI(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/LinkedHashMap;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker$lambda$5(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/LinkedHashMap;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$mYchzF_N7voZV7JWjjCVvEXKwQs(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->showLocalBackupImportPicker$lambda$0(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$mnUFZbxV4sGiBaS0KPjid7vRdtI(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$7(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$piu_49o6Iwkb8Czsefws-Atl0EM(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$21(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q_GtModIDC6gzglVf9_9QPCIhlQ(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->importBackupLauncher$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r2ATvIFNY4qxaiFWAfCyzqVt2ck(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->sendEmailFeedback$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$s7kqZxpnY17Ek4gWiZpYaCvcvas(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;I)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$lambda$11(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sANdZlq1oG-5rNV1j9dJldO7mw8(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$2(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$t3pkMiW15NCE2_0-pJ7PR1ywJ8o(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$6(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$t8UnfYyT0b1nSe9uYYaWYXOtQuY(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$8(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tKWErhile9fTsU9fjf4wbu-6dEs(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$lambda$4(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tvl7-5ZxRM0dqJcZtMi9GQbYzG0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showKeyboardTypeDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ug-SDcqlq2zlLHgDpzCdlWXaUk0(Landroid/widget/EditText;Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->showBackupPasswordDialog$lambda$3(Landroid/widget/EditText;Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$vviNGyEQ1-0dqMSOQAwp-eUnci8(Landroidx/appcompat/app/AlertDialog;Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker$lambda$8(Landroidx/appcompat/app/AlertDialog;Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zpbb3JEyic_SyHTVRUpWA6Zup_k(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->onViewCreated$lambda$11(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SettingsFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SettingsFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SettingsFragment;->Companion:Lcom/gunes/tv/SettingsFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SettingsFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 60
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 83
    const-string/jumbo v0, "theme_mode"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->THEME_KEY:Ljava/lang/String;

    .line 84
    const-string v0, "AppSettings"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->PREFS_NAME:Ljava/lang/String;

    .line 85
    const-string v0, "GunesTV_VPN"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->TAG_VPN:Ljava/lang/String;

    .line 86
    const-string v0, "GunesTV_Feedback"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    .line 87
    const-string v0, "https://oktay2617.github.io/gunes-tv-guide/"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->USAGE_GUIDE_REMOTE_URL:Ljava/lang/String;

    .line 88
    const-string v0, "file:///android_asset/usage_guide_tr.html"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->USAGE_GUIDE_FALLBACK_ASSET_URL:Ljava/lang/String;

    .line 89
    const-string v0, "oktay2617@gmail.com"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_EMAIL:Ljava/lang/String;

    .line 90
    const-string v0, "feedback"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_DIR:Ljava/lang/String;

    .line 91
    const-string v0, "feedback-log.txt"

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_FILE_NAME:Ljava/lang/String;

    const/16 v0, 0x4b0

    .line 92
    iput v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOGCAT_LINE_COUNT:I

    const v0, 0x2bf20

    .line 93
    iput v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_CHAR_LIMIT:I

    .line 96
    const-string v0, "com.whatsapp.w4b"

    .line 97
    const-string v1, "org.telegram.messenger"

    const-string v2, "com.whatsapp"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_SHARE_PACKAGES:Ljava/util/List;

    .line 99
    sget-object v0, Lkotlin/LazyThreadSafetyMode;->NONE:Lkotlin/LazyThreadSafetyMode;

    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-static {v0, v1}, Lkotlin/LazyKt;->lazy(Lkotlin/LazyThreadSafetyMode;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->backupManager$delegate:Lkotlin/Lazy;

    .line 101
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportSections:Ljava/util/Set;

    .line 105
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$CreateDocument;

    const-string v1, "application/zip"

    invoke-direct {v0, v1}, Landroidx/activity/result/contract/ActivityResultContracts$CreateDocument;-><init>(Ljava/lang/String;)V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 104
    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/SettingsFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string/jumbo v1, "registerForActivityResult(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->exportBackupLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 117
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 116
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p0, v0, v2}, Lcom/gunes/tv/SettingsFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->importBackupLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 125
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 124
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p0, v0, v2}, Lcom/gunes/tv/SettingsFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->importBackupGetContentLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 1619
    new-instance v0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitchListener:Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;

    return-void
.end method

.method public static final synthetic access$buildBackupPreviewMessage(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupPreviewResult;)Ljava/lang/String;
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->buildBackupPreviewMessage(Lcom/gunes/tv/BackupPreviewResult;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$confirmBackupImport(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Z)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->confirmBackupImport(Landroid/net/Uri;Ljava/util/Set;Z)V

    return-void
.end method

.method public static final synthetic access$createFeedbackLogAttachmentUri(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;)Landroid/net/Uri;
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->createFeedbackLogAttachmentUri(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBackupManager(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getBackupManager()Lcom/gunes/tv/AppBackupManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTAG_VPN$p(Lcom/gunes/tv/SettingsFragment;)Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/gunes/tv/SettingsFragment;->TAG_VPN:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->hideBackupProgress()V

    return-void
.end method

.method public static final synthetic access$openFeedbackEmailComposer(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->openFeedbackEmailComposer(Landroid/net/Uri;)V

    return-void
.end method

.method public static final synthetic access$shareBackupFile(Lcom/gunes/tv/SettingsFragment;Ljava/io/File;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->shareBackupFile(Ljava/io/File;)V

    return-void
.end method

.method public static final synthetic access$showBackupError(Lcom/gunes/tv/SettingsFragment;Ljava/lang/Throwable;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showBackupError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static final synthetic access$showBackupSectionPicker(Lcom/gunes/tv/SettingsFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 60
    invoke-direct/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final synthetic access$showImportCompletedDialog(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupImportResult;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->showImportCompletedDialog(Lcom/gunes/tv/BackupImportResult;)V

    return-void
.end method

.method public static final synthetic access$showInstallDialog(Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showInstallDialog()V

    return-void
.end method

.method public static final synthetic access$showSingleColorEditor$updatePreviewFromPicker(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V
    .locals 0

    .line 60
    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$updatePreviewFromPicker(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

    return-void
.end method

.method public static final synthetic access$showUsageGuideWebView$loadFallback(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/webkit/WebView;Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    .line 60
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showUsageGuideWebView$loadFallback(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/webkit/WebView;Lcom/gunes/tv/SettingsFragment;)V

    return-void
.end method

.method public static final synthetic access$showVpnCompatibilityDialog(Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showVpnCompatibilityDialog()V

    return-void
.end method

.method private static final backupManager_delegate$lambda$0(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;
    .locals 2

    .line 99
    new-instance v0, Lcom/gunes/tv/AppBackupManager;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lcom/gunes/tv/AppBackupManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private final buildBackupPreviewMessage(Lcom/gunes/tv/BackupPreviewResult;)Ljava/lang/String;
    .locals 5

    .line 894
    invoke-virtual {p1}, Lcom/gunes/tv/BackupPreviewResult;->getAppVersionName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v0, Lcom/gunes/tv/R$string;->common_unknown:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    check-cast v0, Ljava/lang/String;

    .line 895
    invoke-virtual {p1}, Lcom/gunes/tv/BackupPreviewResult;->getCreatedAtEpochMs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    const/4 v1, 0x2

    const/4 v2, 0x3

    .line 896
    invoke-static {v1, v2}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v1

    .line 897
    new-instance v2, Ljava/util/Date;

    invoke-virtual {p1}, Lcom/gunes/tv/BackupPreviewResult;->getCreatedAtEpochMs()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 899
    :cond_1
    sget v1, Lcom/gunes/tv/R$string;->common_unknown:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 901
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected()Z

    move-result p1

    if-eqz p1, :cond_2

    sget p1, Lcom/gunes/tv/R$string;->settings_backup_password_enter_title:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n\ud83d\udd12 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const-string p1, ""

    .line 903
    :goto_1
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_import_picker_message:I

    .line 905
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 902
    invoke-virtual {p0, v2, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 906
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final buildFeedbackBody()Ljava/lang/String;
    .locals 5

    .line 1952
    sget v0, Lcom/gunes/tv/R$string;->settings_feedback_body_template:I

    .line 1953
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getAppVersion()Ljava/lang/String;

    move-result-object v1

    .line 1954
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1955
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1956
    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 1951
    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final buildFeedbackLogContents(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x2

    .line 1976
    invoke-static {v0, v0}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    .line 1979
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 1980
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 1981
    :cond_0
    sget v1, Lcom/gunes/tv/R$string;->common_unknown:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1982
    :cond_1
    sget-object v2, Lcom/gunes/tv/AppCrashReporter;->INSTANCE:Lcom/gunes/tv/AppCrashReporter;

    invoke-virtual {v2, p1}, Lcom/gunes/tv/AppCrashReporter;->readLastCrashReport(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 1984
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1985
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Generated At: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1986
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Package: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1987
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getAppVersion()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "App Version: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1988
    sget-object p1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Device: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1989
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Android: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (SDK "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1990
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "Locale: "

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1991
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Process ID: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1993
    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_3

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 1994
    :cond_2
    const-string v1, "Last Captured Crash\n===================\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1996
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1999
    :cond_3
    :goto_0
    const-string p1, "Recent Logcat\n=============\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2001
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->collectRecentLogcat()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1984
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final buildLocalBackupListLabel(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x3

    .line 592
    invoke-static {v0, v1}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    .line 593
    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 595
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getAbsolutePath(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    const-string v3, "/backups"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, ""

    goto :goto_0

    .line 596
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "/Download"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    const-string v2, " "

    if-eqz v1, :cond_1

    sget v1, Lcom/gunes/tv/R$string;->settings_backup_location_downloads:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 597
    :cond_1
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_location_external:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 599
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final canLaunchDocumentIntent(Landroid/content/Intent;)Z
    .locals 2

    .line 630
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->queryIntentActivitiesCompat(Landroid/content/Intent;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 2208
    instance-of v0, p1, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 2209
    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 631
    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->isBrokenTvDocumentsStub(Landroid/content/pm/ResolveInfo;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method private final collectRecentLogcat()Ljava/lang/String;
    .locals 10

    .line 2006
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 2014
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--pid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2016
    iget v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOGCAT_LINE_COUNT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const-string v3, "logcat"

    const-string v4, "-d"

    const-string v5, "-v"

    const-string/jumbo v6, "threadtime"

    const-string v8, "-t"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 2009
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 2008
    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->runLogcatCommand(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 2026
    iget v1, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOGCAT_LINE_COUNT:I

    div-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const-string v2, "logcat"

    const-string v3, "-d"

    const-string v4, "-v"

    const-string/jumbo v5, "threadtime"

    const-string v6, "-t"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 2020
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 2019
    invoke-direct {p0, v1}, Lcom/gunes/tv/SettingsFragment;->runLogcatCommand(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 2007
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 2031
    check-cast v0, Ljava/lang/Iterable;

    .line 2273
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 2032
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 2033
    iget v0, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_CHAR_LIMIT:I

    invoke-static {v1, v0}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 2034
    :cond_2
    const-string v0, "Log kaydi okunamadi."

    return-object v0
.end method

.method private final confirmBackupImport(Landroid/net/Uri;Ljava/util/Set;Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;Z)V"
        }
    .end annotation

    .line 832
    invoke-direct {p0, p2}, Lcom/gunes/tv/SettingsFragment;->sectionsInDisplayOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .line 833
    const-string v0, "\n"

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v7, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda51;

    invoke-direct {v7, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda51;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    const/16 v8, 0x1e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 836
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_mode_merge:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$string;->settings_backup_mode_merge_desc:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 837
    sget v3, Lcom/gunes/tv/R$string;->settings_backup_mode_overwrite:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$string;->settings_backup_mode_overwrite_desc:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 839
    new-instance v3, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 841
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 842
    sget v4, Lcom/gunes/tv/R$string;->settings_backup_mode_title:I

    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 843
    sget v4, Lcom/gunes/tv/R$string;->settings_backup_import_picker_title:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 844
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda52;

    invoke-direct {v2, v3}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda52;-><init>(Lkotlin/jvm/internal/Ref$IntRef;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 847
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_import:I

    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda53;

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move v4, p3

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda53;-><init>(Lkotlin/jvm/internal/Ref$IntRef;ZLcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 861
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 862
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final confirmBackupImport$lambda$0(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupSection;)Ljava/lang/CharSequence;
    .locals 1

    const-string/jumbo v0, "section"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 833
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getBackupSectionTitleRes(Lcom/gunes/tv/BackupSection;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "- "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final confirmBackupImport$lambda$1(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 845
    iput p2, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    return-void
.end method

.method private static final confirmBackupImport$lambda$2(Lkotlin/jvm/internal/Ref$IntRef;ZLcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 848
    iget p0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-nez p0, :cond_0

    sget-object p0, Lcom/gunes/tv/RestoreMode;->MERGE:Lcom/gunes/tv/RestoreMode;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/gunes/tv/RestoreMode;->OVERWRITE:Lcom/gunes/tv/RestoreMode;

    :goto_0
    if-eqz p1, :cond_1

    .line 850
    new-instance p1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda39;

    invoke-direct {p1, p2, p3, p4, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda39;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;)V

    const/4 p0, 0x0

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/SettingsFragment;->showBackupPasswordDialog(ZLkotlin/jvm/functions/Function1;)V

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 858
    invoke-direct {p2, p3, p4, p0, p1}, Lcom/gunes/tv/SettingsFragment;->importBackup(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V

    return-void
.end method

.method private static final confirmBackupImport$lambda$2$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    .line 851
    move-object v0, p4

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 855
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->importBackup(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V

    .line 856
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 852
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/gunes/tv/R$string;->settings_backup_password_invalid:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 853
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final createFeedbackLogAttachmentUri(Landroid/content/Context;)Landroid/net/Uri;
    .locals 4

    const/4 v0, 0x0

    .line 1961
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/SettingsFragment;

    .line 1962
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_DIR:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1963
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_FILE_NAME:Ljava/lang/String;

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1964
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->buildFeedbackLogContents(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v2, v1, v0, v3, v0}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 1967
    const-string v1, "com.gunes.tv.fileprovider"

    .line 1965
    invoke-static {p1, v1, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1961
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1970
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1971
    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    const-string v3, "Geri bildirim log dosyasi hazirlanamadi."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1972
    :cond_0
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p1

    :goto_1
    check-cast v0, Landroid/net/Uri;

    return-object v0
.end method

.method private final createPresetColorGrid(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)Landroid/widget/GridLayout;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/widget/GridLayout;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1465
    const-string v2, "#FFE53935"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1466
    const-string v2, "#FFD81B60"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1467
    const-string v2, "#FF8E24AA"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1468
    const-string v2, "#FF5E35B1"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1469
    const-string v2, "#FF3949AB"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 1470
    const-string v2, "#FF1E88E5"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 1471
    const-string v2, "#FF039BE5"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1472
    const-string v2, "#FF00ACC1"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 1473
    const-string v2, "#FF00897B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 1474
    const-string v2, "#FF43A047"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 1475
    const-string v2, "#FF7CB342"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 1476
    const-string v2, "#FFC0CA33"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 1477
    const-string v2, "#FFFDD835"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 1478
    const-string v2, "#FFFFB300"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    .line 1479
    const-string v2, "#FFFB8C00"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 1480
    const-string v2, "#FFF4511E"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    .line 1481
    const-string v2, "#FF6D4C41"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    .line 1482
    const-string v2, "#FF757575"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 1483
    const-string v2, "#FF546E7A"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    .line 1484
    const-string v2, "#FFFFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    .line 1485
    const-string v2, "#FF000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    filled-new-array/range {v3 .. v23}, [Ljava/lang/Integer;

    move-result-object v2

    .line 1464
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 1488
    new-instance v3, Landroid/widget/GridLayout;

    invoke-direct {v3, v1}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x7

    .line 1490
    invoke-virtual {v3, v4}, Landroid/widget/GridLayout;->setColumnCount(I)V

    const/4 v4, 0x0

    .line 1491
    invoke-virtual {v3, v4}, Landroid/widget/GridLayout;->setUseDefaultMargins(Z)V

    .line 1492
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 1499
    check-cast v2, Ljava/lang/Iterable;

    .line 2227
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v6, v4

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v8, v6, 0x1

    if-gez v6, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 1500
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1501
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/view/View;->setId(I)V

    .line 1502
    new-instance v10, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v10}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 1503
    div-int/lit8 v11, v6, 0x7

    invoke-static {v11}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v11

    iput-object v11, v10, Landroid/widget/GridLayout$LayoutParams;->rowSpec:Landroid/widget/GridLayout$Spec;

    .line 1504
    rem-int/lit8 v6, v6, 0x7

    invoke-static {v6}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v6

    iput-object v6, v10, Landroid/widget/GridLayout$LayoutParams;->columnSpec:Landroid/widget/GridLayout$Spec;

    const/high16 v6, 0x42000000    # 32.0f

    .line 1505
    invoke-direct {v0, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 1506
    invoke-direct {v0, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v6

    iput v6, v10, Landroid/widget/GridLayout$LayoutParams;->height:I

    const/high16 v6, 0x40800000    # 4.0f

    .line 1507
    invoke-direct {v0, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v11

    invoke-direct {v0, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v12

    invoke-direct {v0, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v13

    invoke-direct {v0, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v6

    invoke-virtual {v10, v11, v12, v13, v6}, Landroid/widget/GridLayout$LayoutParams;->setMargins(IIII)V

    .line 1502
    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1509
    invoke-static {v1, v0, v7, v4}, Lcom/gunes/tv/SettingsFragment;->createPresetColorGrid$lambda$0$buildSwatchBackground(Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;IZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v9, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v6, 0x1

    .line 1510
    invoke-virtual {v9, v6}, Landroid/view/View;->setClickable(Z)V

    .line 1511
    invoke-virtual {v9, v6}, Landroid/view/View;->setFocusable(Z)V

    .line 1512
    invoke-virtual {v9, v6}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 1513
    new-instance v6, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda21;

    move-object/from16 v10, p2

    invoke-direct {v6, v10, v7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda21;-><init>(Lkotlin/jvm/functions/Function1;I)V

    invoke-virtual {v9, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1514
    new-instance v6, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda22;

    invoke-direct {v6, v7, v1, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda22;-><init>(ILandroid/content/Context;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v9, v6}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1520
    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1521
    invoke-virtual {v3, v9}, Landroid/widget/GridLayout;->addView(Landroid/view/View;)V

    move v6, v8

    goto/16 :goto_0

    .line 1523
    :cond_1
    move-object v1, v5

    check-cast v1, Ljava/lang/Iterable;

    .line 2230
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v6, v4, 0x1

    if-gez v4, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_2
    check-cast v2, Landroid/view/View;

    .line 1524
    rem-int/lit8 v7, v4, 0x7

    if-eqz v7, :cond_3

    add-int/lit8 v8, v4, -0x1

    .line 1525
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/view/View;->setNextFocusLeftId(I)V

    :cond_3
    const/4 v8, 0x6

    if-eq v7, v8, :cond_4

    .line 1527
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_4

    .line 1528
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/view/View;->setNextFocusRightId(I)V

    :cond_4
    add-int/lit8 v7, v4, -0x7

    if-ltz v7, :cond_5

    .line 1531
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/view/View;->setNextFocusUpId(I)V

    :cond_5
    add-int/lit8 v4, v4, 0x7

    .line 1533
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_6

    .line 1534
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getId()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setNextFocusDownId(I)V

    :cond_6
    move v4, v6

    goto :goto_1

    :cond_7
    return-object v3
.end method

.method private static final createPresetColorGrid$lambda$0$1$0$1(Lkotlin/jvm/functions/Function1;ILandroid/view/View;)V
    .locals 0

    .line 1513
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final createPresetColorGrid$lambda$0$1$0$2(ILandroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;Z)V
    .locals 0

    .line 1515
    invoke-static {p1, p2, p0, p4}, Lcom/gunes/tv/SettingsFragment;->createPresetColorGrid$lambda$0$buildSwatchBackground(Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;IZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p3, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const p0, 0x3f8a3d71    # 1.08f

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p4, :cond_0

    move p2, p0

    goto :goto_0

    :cond_0
    move p2, p1

    .line 1516
    :goto_0
    invoke-virtual {p3, p2}, Landroid/view/View;->setScaleX(F)V

    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    move p0, p1

    .line 1517
    :goto_1
    invoke-virtual {p3, p0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method private static final createPresetColorGrid$lambda$0$buildSwatchBackground(Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;IZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 1494
    sget-object v0, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {v0, p0, p2, v1}, Lcom/gunes/tv/UiColorDrawables;->buildRoundedRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    if-eqz p3, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 1495
    :goto_0
    invoke-direct {p1, v0}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result p1

    if-eqz p3, :cond_1

    .line 1496
    sget-object p3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p3, p0}, Lcom/gunes/tv/AppColors;->focus(Landroid/content/Context;)I

    move-result p0

    goto :goto_1

    :cond_1
    sget-object p3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p3, p0}, Lcom/gunes/tv/AppColors;->border(Landroid/content/Context;)I

    move-result p0

    .line 1497
    :goto_1
    invoke-virtual {p2, p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object p2
.end method

.method private final dp(F)I
    .locals 1

    .line 1541
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    return p1
.end method

.method private final exportBackup(Landroid/net/Uri;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 662
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_progress_export:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->showBackupProgress(Ljava/lang/String;)V

    .line 663
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/gunes/tv/SettingsFragment$exportBackup$1;

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v7, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/SettingsFragment$exportBackup$1;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Ljava/io/File;Lkotlin/coroutines/Continuation;)V

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic exportBackup$default(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move-object p4, v0

    .line 656
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->exportBackup(Landroid/net/Uri;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static final exportBackupLauncher$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 7

    .line 107
    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportSections:Ljava/util/Set;

    .line 108
    iget-object v4, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportPassword:Ljava/lang/String;

    .line 109
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportSections:Ljava/util/Set;

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportPassword:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 111
    move-object v0, v2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 112
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SettingsFragment;->exportBackup$default(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private final getAppVersion()Ljava/lang/String;
    .locals 3

    .line 1712
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 1713
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    sget v0, Lcom/gunes/tv/R$string;->common_unknown:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1714
    :catch_0
    sget v0, Lcom/gunes/tv/R$string;->common_error:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getBackupManager()Lcom/gunes/tv/AppBackupManager;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->backupManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/AppBackupManager;

    return-object v0
.end method

.method private final getBackupSectionDescriptionRes(Lcom/gunes/tv/BackupSection;)I
    .locals 1

    .line 1059
    sget-object v0, Lcom/gunes/tv/SettingsFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/BackupSection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 1069
    :pswitch_0
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_security_desc:I

    return p1

    .line 1068
    :pswitch_1
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_browser_desc:I

    return p1

    .line 1067
    :pswitch_2
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_player_desc:I

    return p1

    .line 1066
    :pswitch_3
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_subtitle_desc:I

    return p1

    .line 1065
    :pswitch_4
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_search_history_desc:I

    return p1

    .line 1064
    :pswitch_5
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_appearance_desc:I

    return p1

    .line 1063
    :pswitch_6
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_language_desc:I

    return p1

    .line 1062
    :pswitch_7
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_vod_desc:I

    return p1

    .line 1061
    :pswitch_8
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_live_activity_desc:I

    return p1

    .line 1060
    :pswitch_9
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_live_sources_desc:I

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final getBackupSectionTitleRes(Lcom/gunes/tv/BackupSection;)I
    .locals 1

    .line 1044
    sget-object v0, Lcom/gunes/tv/SettingsFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/BackupSection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 1054
    :pswitch_0
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_security:I

    return p1

    .line 1053
    :pswitch_1
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_browser:I

    return p1

    .line 1052
    :pswitch_2
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_player:I

    return p1

    .line 1051
    :pswitch_3
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_subtitle:I

    return p1

    .line 1050
    :pswitch_4
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_search_history:I

    return p1

    .line 1049
    :pswitch_5
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_appearance:I

    return p1

    .line 1048
    :pswitch_6
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_language:I

    return p1

    .line 1047
    :pswitch_7
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_vod:I

    return p1

    .line 1046
    :pswitch_8
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_live_activity:I

    return p1

    .line 1045
    :pswitch_9
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_section_live_sources:I

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final getFeedbackTargetApps()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;",
            ">;"
        }
    .end annotation

    .line 1788
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1789
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1790
    new-instance v1, Landroid/content/Intent;

    const-string v2, "mailto:"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.intent.action.SENDTO"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v2, 0x0

    .line 1791
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    const-string/jumbo v3, "queryIntentActivities(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 2238
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 2247
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "name"

    const/4 v7, 0x0

    if-eqz v5, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 2246
    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 1795
    iget-object v8, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v8, :cond_1

    goto :goto_2

    .line 1796
    :cond_1
    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 1797
    invoke-virtual {v5, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 1798
    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-lez v10, :cond_2

    move-object v7, v5

    :cond_2
    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    move-object v7, v9

    .line 1800
    :goto_1
    new-instance v5, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;

    .line 1801
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1802
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1803
    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1804
    sget-object v6, Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;->EMAIL:Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;

    .line 1800
    invoke-direct {v5, v7, v9, v8, v6}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;)V

    move-object v7, v5

    :goto_2
    if-eqz v7, :cond_0

    .line 2246
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2250
    :cond_4
    check-cast v4, Ljava/util/List;

    .line 1808
    new-instance v1, Landroid/content/Intent;

    const-string v5, "android.intent.action.SEND"

    invoke-direct {v1, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1809
    const-string/jumbo v5, "text/plain"

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1810
    sget v5, Lcom/gunes/tv/R$string;->settings_feedback_subject:I

    invoke-virtual {p0, v5}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v8, "android.intent.extra.TEXT"

    invoke-virtual {v1, v8, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1807
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1814
    check-cast v1, Ljava/lang/Iterable;

    .line 2251
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 2260
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2259
    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 1815
    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v5, :cond_6

    :goto_4
    move-object v9, v7

    goto :goto_7

    .line 1816
    :cond_6
    iget-object v8, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 1817
    iget-object v9, p0, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_SHARE_PACKAGES:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_4

    .line 1819
    :cond_7
    invoke-virtual {v3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 1820
    move-object v9, v3

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_8

    goto :goto_5

    :cond_8
    move-object v3, v7

    :goto_5
    if-eqz v3, :cond_9

    goto :goto_6

    :cond_9
    move-object v3, v8

    .line 1822
    :goto_6
    new-instance v9, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;

    .line 1823
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1824
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1825
    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1826
    sget-object v10, Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;->SHARE:Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;

    .line 1822
    invoke-direct {v9, v3, v8, v5, v10}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;)V

    :goto_7
    if-eqz v9, :cond_5

    .line 2259
    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 2263
    :cond_a
    check-cast v2, Ljava/util/List;

    .line 1830
    check-cast v4, Ljava/util/Collection;

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v4, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2264
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 2265
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2266
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2267
    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;

    .line 1831
    invoke-virtual {v4}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 2268
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 2269
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 2271
    :cond_c
    check-cast v2, Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 2272
    new-instance v0, Lcom/gunes/tv/SettingsFragment$getFeedbackTargetApps$$inlined$sortedBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment$getFeedbackTargetApps$$inlined$sortedBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final hideBackupProgress()V
    .locals 1

    .line 1139
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->backupProgressDialog:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 1140
    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment;->backupProgressDialog:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private final importBackup(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lcom/gunes/tv/RestoreMode;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 871
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_progress_import:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->showBackupProgress(Ljava/lang/String;)V

    .line 872
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/gunes/tv/SettingsFragment$importBackup$1;

    const/4 v8, 0x0

    move-object v4, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/SettingsFragment$importBackup$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic importBackup$default(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 868
    sget-object p3, Lcom/gunes/tv/RestoreMode;->OVERWRITE:Lcom/gunes/tv/RestoreMode;

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    .line 865
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->importBackup(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V

    return-void
.end method

.method private static final importBackupGetContentLauncher$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 128
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->prepareBackupImport(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method private static final importBackupLauncher$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 120
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->prepareBackupImport(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method private final isBrokenTvDocumentsStub(Landroid/content/pm/ResolveInfo;)Z
    .locals 3

    .line 649
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 650
    :cond_0
    iget-object v1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_1

    move-object v1, v2

    .line 651
    :cond_1
    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, p1

    .line 652
    :goto_0
    const-string p1, "com.google.android.tv.frameworkpackagestubs"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_4

    .line 653
    check-cast v2, Ljava/lang/CharSequence;

    const-string p1, "DocumentsStub"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method private final launchBackupExport(Ljava/util/Set;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 525
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->supportsCreateDocumentPicker()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 526
    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportSections:Ljava/util/Set;

    .line 527
    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportPassword:Ljava/lang/String;

    .line 529
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->exportBackupLauncher:Landroidx/activity/result/ActivityResultLauncher;

    sget-object v1, Lcom/gunes/tv/AppBackupManager;->Companion:Lcom/gunes/tv/AppBackupManager$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/AppBackupManager$Companion;->buildSuggestedFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 532
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportSections:Ljava/util/Set;

    const/4 v1, 0x0

    .line 533
    iput-object v1, p0, Lcom/gunes/tv/SettingsFragment;->pendingExportPassword:Ljava/lang/String;

    .line 534
    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    const-string v2, "CreateDocument ba\u015flat\u0131lamad\u0131, yerel yede\u011fe d\u00fc\u015f\u00fcl\u00fcyor"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 538
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getBackupManager()Lcom/gunes/tv/AppBackupManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/AppBackupManager;->createLocalBackupFile()Ljava/io/File;

    move-result-object v0

    .line 539
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "fromFile(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, p1, v0, p2}, Lcom/gunes/tv/SettingsFragment;->exportBackup(Landroid/net/Uri;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic launchBackupExport$default(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 524
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->launchBackupExport(Ljava/util/Set;Ljava/lang/String;)V

    return-void
.end method

.method private final launchBackupImport()V
    .locals 4

    .line 543
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->supportsOpenDocumentPicker()Z

    move-result v0

    const-string v1, "*/*"

    if-eqz v0, :cond_0

    .line 545
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->importBackupLauncher:Landroidx/activity/result/ActivityResultLauncher;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 548
    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    const-string v3, "OpenDocument ba\u015flat\u0131lamad\u0131, alternatif i\u00e7e aktarma deneniyor"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 552
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->supportsGetContentPicker()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 554
    :try_start_1
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->importBackupGetContentLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v0

    .line 557
    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    const-string v2, "GetContent ba\u015flat\u0131lamad\u0131, yerel yedek listesi a\u00e7\u0131l\u0131yor"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 561
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showLocalBackupImportPicker()V

    return-void
.end method

.method private final launchFeedbackTargetApp(Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    move-object/from16 v2, p4

    .line 1841
    invoke-virtual {v1}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    const-string/jumbo v4, "requireContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1842
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 1845
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getMode()Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;

    move-result-object v6

    sget-object v7, Lcom/gunes/tv/SettingsFragment$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {v6}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;->ordinal()I

    move-result v6

    aget v6, v7, v6
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "android.intent.action.SENDTO"

    const-string v8, "android.intent.extra.STREAM"

    const-string v9, "&body="

    const-string v10, "?subject="

    const-string v11, "android.intent.extra.TEXT"

    const-string/jumbo v12, "text/plain"

    const-string v13, "android.intent.action.SEND"

    const/4 v14, 0x1

    const-string v15, "mailto:"

    if-eq v6, v14, :cond_3

    const/4 v5, 0x2

    if-ne v6, v5, :cond_2

    if-eqz v2, :cond_0

    .line 1879
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 1878
    invoke-virtual {v3, v5, v2, v14}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 1884
    :cond_0
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1885
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getActivityName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1886
    invoke-virtual {v5, v12}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1887
    invoke-virtual {v5, v11, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v2, :cond_1

    .line 1889
    move-object v6, v2

    check-cast v6, Landroid/os/Parcelable;

    invoke-virtual {v5, v8, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1891
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 1892
    iget-object v8, v1, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_FILE_NAME:Ljava/lang/String;

    check-cast v8, Ljava/lang/CharSequence;

    .line 1890
    invoke-static {v6, v8, v2}, Landroid/content/ClipData;->newUri(Landroid/content/ContentResolver;Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v6, 0x1

    .line 1895
    invoke-virtual {v5, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1
    move-object/from16 v14, p2

    goto/16 :goto_0

    .line 1845
    :cond_2
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_3
    if-nez v2, :cond_4

    .line 1849
    iget-object v5, v1, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_EMAIL:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1848
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 1851
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v7, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1852
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getActivityName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v5, v8}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-object/from16 v14, p2

    move-object v5, v6

    goto :goto_0

    .line 1856
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    .line 1855
    invoke-virtual {v3, v5, v2, v6}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 1860
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1861
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getActivityName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1862
    invoke-virtual {v5, v12}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1863
    const-string v6, "android.intent.extra.EMAIL"

    iget-object v14, v1, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_EMAIL:Ljava/lang/String;

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 1864
    const-string v6, "android.intent.extra.SUBJECT"

    move-object/from16 v14, p2

    invoke-virtual {v5, v6, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1865
    invoke-virtual {v5, v11, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1866
    move-object v6, v2

    check-cast v6, Landroid/os/Parcelable;

    invoke-virtual {v5, v8, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1868
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 1869
    iget-object v8, v1, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_LOG_FILE_NAME:Ljava/lang/String;

    check-cast v8, Ljava/lang/CharSequence;

    .line 1867
    invoke-static {v6, v8, v2}, Landroid/content/ClipData;->newUri(Landroid/content/ContentResolver;Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v6, 0x1

    .line 1872
    invoke-virtual {v5, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1901
    :goto_0
    invoke-virtual {v5, v4}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 1902
    invoke-virtual {v1, v5}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_5
    if-eqz v2, :cond_7

    .line 1909
    sget v2, Lcom/gunes/tv/R$string;->settings_feedback_attachment_fallback:I

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    .line 1907
    invoke-static {v3, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    .line 1911
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 1913
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getMode()Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;

    move-result-object v2

    sget-object v5, Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;->EMAIL:Lcom/gunes/tv/SettingsFragment$FeedbackTargetMode;

    if-ne v2, v5, :cond_6

    .line 1915
    iget-object v2, v1, Lcom/gunes/tv/SettingsFragment;->FEEDBACK_EMAIL:Ljava/lang/String;

    invoke-static {v14}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1914
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1918
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v7, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1919
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getActivityName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1917
    invoke-virtual {v1, v2}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 1925
    :cond_6
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1926
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getActivityName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1927
    invoke-virtual {v2, v12}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1928
    invoke-virtual {v2, v11, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1930
    invoke-virtual {v2, v4}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1931
    invoke-virtual {v1, v2}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1937
    iget-object v2, v1, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    .line 1938
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Secilen geri bildirim uygulamasi acilamadi: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1939
    check-cast v0, Ljava/lang/Throwable;

    .line 1936
    invoke-static {v2, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1945
    :cond_7
    sget v0, Lcom/gunes/tv/R$string;->settings_email_app_not_found:I

    invoke-virtual {v1, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    .line 1943
    invoke-static {v3, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1947
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 1

    .line 154
    new-instance p1, Lcom/gunes/tv/WifiTransferDialog;

    invoke-direct {p1}, Lcom/gunes/tv/WifiTransferDialog;-><init>()V

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string v0, "WifiTransferDialog"

    invoke-virtual {p1, p0, v0}, Lcom/gunes/tv/WifiTransferDialog;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private static final onViewCreated$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 1

    .line 158
    new-instance p1, Lcom/gunes/tv/HomeSectionsConfigDialog;

    invoke-direct {p1}, Lcom/gunes/tv/HomeSectionsConfigDialog;-><init>()V

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string v0, "HomeSectionsConfigDialog"

    invoke-virtual {p1, p0, v0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private static final onViewCreated$lambda$10(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 218
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/MainActivityAdsKt;->showSupportAd(Lcom/gunes/tv/MainActivity;)V

    :cond_1
    return-void
.end method

.method private static final onViewCreated$lambda$11(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 219
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->sendEmailFeedback()V

    return-void
.end method

.method private static final onViewCreated$lambda$12(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 220
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showUsageGuideWebView()V

    return-void
.end method

.method private static final onViewCreated$lambda$13(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 2

    .line 222
    const-string p1, "https://oktay2617.github.io/gunes-tv-privacy/"

    .line 224
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 226
    :catch_0
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->settings_browser_not_found:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final onViewCreated$lambda$14(Lcom/gunes/tv/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 236
    invoke-static {p0}, Lcom/gunes/tv/ConsentHelperKt;->showPrivacyOptions(Lcom/gunes/tv/MainActivity;)V

    return-void
.end method

.method private static final onViewCreated$lambda$15(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V
    .locals 0

    .line 259
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->prepareBackupImport(Landroid/net/Uri;)V

    return-void
.end method

.method private static final onViewCreated$lambda$2(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 187
    iget-object p0, p0, Lcom/gunes/tv/SettingsFragment;->btnBackupExport:Landroid/widget/Button;

    if-nez p0, :cond_0

    const-string p0, "btnBackupExport"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/Button;->performClick()Z

    return-void
.end method

.method private static final onViewCreated$lambda$3(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 199
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$4(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 202
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$5(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 205
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$6(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 208
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$7(Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 211
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$8(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 216
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showDnsTestWebView()V

    return-void
.end method

.method private static final onViewCreated$lambda$9(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 217
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showSpeedTestDialog()V

    return-void
.end method

.method private final openExternalUrl(Ljava/lang/String;)V
    .locals 4

    .line 2170
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2172
    :cond_0
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2173
    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2175
    :catch_0
    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final openFeedbackEmailComposer(Landroid/net/Uri;)V
    .locals 2

    .line 1751
    sget v0, Lcom/gunes/tv/R$string;->settings_feedback_subject:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1752
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->buildFeedbackBody()Ljava/lang/String;

    move-result-object v1

    .line 1754
    invoke-direct {p0, v0, v1, p1}, Lcom/gunes/tv/SettingsFragment;->showFeedbackEmailAppPicker(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic openFeedbackEmailComposer$default(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 1750
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->openFeedbackEmailComposer(Landroid/net/Uri;)V

    return-void
.end method

.method private final prepareBackupImport(Landroid/net/Uri;)V
    .locals 7

    .line 780
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_progress_reading:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->showBackupProgress(Ljava/lang/String;)V

    .line 781
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;

    const/4 v2, 0x0

    invoke-direct {v0, p1, p0, v2}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final queryIntentActivitiesCompat(Landroid/content/Intent;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 636
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 637
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    const-wide/16 v1, 0x0

    .line 640
    invoke-static {v1, v2}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v1

    .line 638
    invoke-static {v0, p1, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/pm/PackageManager;Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    move-result-object p1

    .line 637
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 644
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    .line 642
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method

.method private final restartApplication()V
    .locals 3

    .line 1097
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/gunes/tv/SplashActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 1098
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1100
    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V

    .line 1101
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void
.end method

.method private final runLogcatCommand(Ljava/util/List;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2038
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/SettingsFragment;

    .line 2039
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p1}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    const/4 v1, 0x1

    .line 2040
    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 2041
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 2042
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const-string v2, "getInputStream(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v1, v3, Ljava/io/BufferedReader;

    if-eqz v1, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v1, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v1

    :goto_0
    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v1, v3

    check-cast v1, Ljava/io/BufferedReader;

    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x0

    :try_start_2
    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 2043
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5

    invoke-static {v0, v3, v4, v2}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Process;JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2044
    invoke-static {v0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Process;)Ljava/lang/Process;

    .line 2046
    :cond_1
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2038
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 2042
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 2038
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2047
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2049
    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment;->TAG_FEEDBACK:Ljava/lang/String;

    .line 2050
    move-object v3, p1

    check-cast v3, Ljava/lang/Iterable;

    const-string p1, " "

    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Logcat komutu calistirilamadi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2048
    invoke-static {v2, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2053
    :cond_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string v0, ""

    :cond_3
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final sectionsInDisplayOrder(Ljava/util/Set;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation

    .line 1040
    invoke-static {}, Lcom/gunes/tv/BackupSection;->values()[Lcom/gunes/tv/BackupSection;

    move-result-object v0

    .line 2215
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 2216
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1040
    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2216
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2217
    :cond_1
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final sendEmailFeedback()V
    .locals 3

    .line 1718
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1719
    sget v1, Lcom/gunes/tv/R$string;->settings_feedback_include_logs_title:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1720
    sget v1, Lcom/gunes/tv/R$string;->settings_feedback_include_logs_message:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1721
    sget v1, Lcom/gunes/tv/R$string;->settings_feedback_include_logs_action:I

    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1743
    sget v1, Lcom/gunes/tv/R$string;->settings_feedback_send_without_logs:I

    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1746
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1747
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final sendEmailFeedback$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 6

    .line 1722
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 1725
    :cond_0
    sget p2, Lcom/gunes/tv/R$string;->settings_feedback_preparing_logs:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    .line 1723
    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    .line 1727
    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 1728
    move-object p2, p0

    check-cast p2, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {p2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance p2, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;

    const/4 v1, 0x0

    invoke-direct {p2, p0, p1, v1}, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    move-object v3, p2

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final sendEmailFeedback$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 1744
    invoke-static {p0, p1, p2, p1}, Lcom/gunes/tv/SettingsFragment;->openFeedbackEmailComposer$default(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;ILjava/lang/Object;)V

    return-void
.end method

.method private final setupAdvancedColorCustomization()V
    .locals 2

    .line 500
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnAdvancedColorCustomize:Landroid/widget/Button;

    if-nez v0, :cond_0

    const-string v0, "btnAdvancedColorCustomize"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda35;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupAdvancedColorCustomization$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 501
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showAdvancedColorCustomizationList()V

    return-void
.end method

.method private final setupBackupActions()V
    .locals 3

    .line 506
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnBackupExport:Landroid/widget/Button;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "btnBackupExport"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 519
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnBackupImport:Landroid/widget/Button;

    if-nez v0, :cond_1

    const-string v0, "btnBackupImport"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupBackupActions$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 6

    .line 508
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_export_picker_title:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string p1, "getString(...)"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 509
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_export_picker_message:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 510
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_export:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 511
    invoke-static {}, Lcom/gunes/tv/BackupSection;->values()[Lcom/gunes/tv/BackupSection;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/ArraysKt;->toSet([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    .line 507
    new-instance v5, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda34;

    invoke-direct {v5, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final setupBackupActions$lambda$0$0(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "selectedSections"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 513
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/SettingsFragment;->showBackupPasswordDialog(ZLkotlin/jvm/functions/Function1;)V

    .line 516
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupBackupActions$lambda$0$0$0(Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    .line 514
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->launchBackupExport(Ljava/util/Set;Ljava/lang/String;)V

    .line 515
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupBackupActions$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 520
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->launchBackupImport()V

    return-void
.end method

.method private final setupKeyboardSelection()V
    .locals 2

    .line 463
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->updateKeyboardButtonText()V

    .line 464
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnKeyboardSelect:Landroid/widget/Button;

    if-nez v0, :cond_0

    const-string v0, "btnKeyboardSelect"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupKeyboardSelection$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 465
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showKeyboardTypeDialog()V

    return-void
.end method

.method private final setupLanguageSelection()V
    .locals 3

    .line 368
    sget-object v0, Lcom/gunes/tv/AppLanguageManager;->INSTANCE:Lcom/gunes/tv/AppLanguageManager;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppLanguageManager;->getSavedLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->updateLanguageButtonText(Ljava/lang/String;)V

    .line 369
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnLanguageSelect:Landroid/widget/Button;

    if-nez v0, :cond_0

    const-string v0, "btnLanguageSelect"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupLanguageSelection$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 369
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showLanguageDialog()V

    return-void
.end method

.method private final setupSubscriptionButton(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 8

    if-nez p1, :cond_0

    goto :goto_0

    .line 2063
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    if-nez v6, :cond_1

    :goto_0
    return-void

    .line 2064
    :cond_1
    sget-object v0, Lcom/gunes/tv/BillingManager;->Companion:Lcom/gunes/tv/BillingManager$Companion;

    invoke-virtual {v0, v6}, Lcom/gunes/tv/BillingManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/BillingManager;

    move-result-object v5

    .line 2131
    sget-object v0, Lcom/gunes/tv/BillingManager;->Companion:Lcom/gunes/tv/BillingManager$Companion;

    invoke-virtual {v0, v6}, Lcom/gunes/tv/BillingManager$Companion;->isSubscribed(Landroid/content/Context;)Z

    move-result v7

    move-object v1, p0

    move-object v0, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 2132
    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi(Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)V

    .line 2134
    new-instance p1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda38;

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v0

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;)V

    move-object v5, v6

    invoke-virtual {v5, v0}, Lcom/gunes/tv/BillingManager;->checkSubscriptionStatus(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method static synthetic setupSubscriptionButton$default(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 2056
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    return-void
.end method

.method private static final setupSubscriptionButton$lambda$6(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)Lkotlin/Unit;
    .locals 2

    .line 2135
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v1, p1

    move-object p1, p0

    move-object p0, v1

    .line 2136
    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi(Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)V

    .line 2138
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSubscriptionButton$updateUi(Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)V
    .locals 8

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p7, :cond_4

    .line 2068
    sget p5, Lcom/gunes/tv/R$string;->settings_subscription_active:I

    invoke-virtual {p1, p5}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p5

    check-cast p5, Ljava/lang/CharSequence;

    invoke-virtual {p0, p5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2069
    sget p5, Lcom/gunes/tv/R$id;->btn_early_access:I

    invoke-virtual {p0, p5}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 2070
    new-instance p5, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda54;

    invoke-direct {p5, p1}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda54;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p0, p5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p2, :cond_0

    .line 2073
    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_0
    if-eqz p3, :cond_1

    .line 2074
    invoke-virtual {p3, v1}, Landroid/widget/Button;->setVisibility(I)V

    :cond_1
    if-eqz p3, :cond_2

    .line 2075
    sget p0, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads:I

    invoke-virtual {p3, p0}, Landroid/widget/Button;->setNextFocusUpId(I)V

    :cond_2
    if-eqz p4, :cond_3

    .line 2076
    sget p0, Lcom/gunes/tv/R$id;->btn_early_access:I

    invoke-virtual {p4, p0}, Landroid/widget/Button;->setNextFocusUpId(I)V

    :cond_3
    if-eqz p3, :cond_b

    .line 2077
    new-instance p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda65;

    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda65;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_4
    if-eqz p3, :cond_5

    .line 2081
    invoke-virtual {p3, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_5
    if-eqz p2, :cond_6

    .line 2082
    invoke-virtual {p2, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 2083
    :cond_6
    sget p7, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads_yearly:I

    invoke-virtual {p0, p7}, Landroid/widget/Button;->setNextFocusDownId(I)V

    if-eqz p2, :cond_7

    .line 2084
    sget p7, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads:I

    invoke-virtual {p2, p7}, Landroid/widget/Button;->setNextFocusUpId(I)V

    :cond_7
    if-eqz p2, :cond_8

    .line 2085
    sget p7, Lcom/gunes/tv/R$id;->btn_send_email_feedback:I

    invoke-virtual {p2, p7}, Landroid/widget/Button;->setNextFocusDownId(I)V

    :cond_8
    if-eqz p4, :cond_9

    .line 2086
    sget p7, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads_yearly:I

    invoke-virtual {p4, p7}, Landroid/widget/Button;->setNextFocusUpId(I)V

    .line 2088
    :cond_9
    sget p7, Lcom/gunes/tv/R$string;->settings_remove_ads_monthly:I

    invoke-virtual {p1, p7}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string p7, "getString(...)"

    invoke-static {v5, p7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2089
    sget v0, Lcom/gunes/tv/R$string;->settings_remove_ads_yearly:I

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, p7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2090
    move-object p7, v5

    check-cast p7, Ljava/lang/CharSequence;

    invoke-virtual {p0, p7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_a

    .line 2091
    move-object p7, v7

    check-cast p7, Ljava/lang/CharSequence;

    invoke-virtual {p2, p7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2093
    :cond_a
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;

    move-object v4, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;)V

    const/4 p0, 0x1

    const/4 p2, 0x0

    invoke-static {p5, v1, v2, p0, p2}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans$default(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 2122
    new-instance p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda74;

    move-object p2, p6

    move-object p6, p3

    move-object p3, p2

    move-object p7, p4

    move-object p2, p5

    move-object p4, v4

    move-object p5, v6

    invoke-direct/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda74;-><init>(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    invoke-virtual {p4, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p5, :cond_b

    .line 2125
    new-instance p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda75;

    invoke-direct/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda75;-><init>(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    invoke-virtual {p5, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_b
    return-void
.end method

.method private static final setupSubscriptionButton$updateUi$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 1

    .line 2071
    sget-object p1, Lcom/gunes/tv/BillingManager;->Companion:Lcom/gunes/tv/BillingManager$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v0, "requireContext(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lcom/gunes/tv/BillingManager$Companion;->openGooglePlaySubscriptions(Landroid/content/Context;)V

    return-void
.end method

.method private static final setupSubscriptionButton$updateUi$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 2078
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showEarlyAccessDialog()V

    return-void
.end method

.method private static final setupSubscriptionButton$updateUi$lambda$2(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;
    .locals 3

    const-string v0, "plans"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2094
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 2095
    :cond_0
    invoke-virtual {p5}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getMonthlyFormattedPrice()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const-string v0, ")"

    const-string v1, " ("

    if-eqz p0, :cond_2

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 2096
    :cond_1
    invoke-virtual {p5}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getMonthlyFormattedPrice()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    goto :goto_1

    .line 2098
    :cond_2
    :goto_0
    move-object p0, p2

    check-cast p0, Ljava/lang/CharSequence;

    .line 2095
    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_5

    .line 2100
    invoke-virtual {p5}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getYearlyFormattedPrice()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    if-eqz p0, :cond_4

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    .line 2101
    :cond_3
    invoke-virtual {p5}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getYearlyFormattedPrice()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    goto :goto_3

    .line 2103
    :cond_4
    :goto_2
    move-object p0, p4

    check-cast p0, Ljava/lang/CharSequence;

    .line 2100
    :goto_3
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2105
    :cond_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSubscriptionButton$updateUi$lambda$4(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 2123
    sget-object p7, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->MONTHLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$startPlan(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager$SubscriptionPlan;)V

    return-void
.end method

.method private static final setupSubscriptionButton$updateUi$lambda$5(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 2126
    sget-object p7, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->YEARLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi$startPlan(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager$SubscriptionPlan;)V

    return-void
.end method

.method private static final setupSubscriptionButton$updateUi$startPlan(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager$SubscriptionPlan;)V
    .locals 10

    .line 2108
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 2109
    :cond_0
    move-object v9, v2

    check-cast v9, Landroid/app/Activity;

    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda29;

    move-object v4, p0

    move-object v8, p1

    move-object v1, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda29;-><init>(Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;)V

    move-object/from16 p0, p7

    invoke-virtual {p1, v9, p0, v0}, Lcom/gunes/tv/BillingManager;->launchSubscriptionFlow(Landroid/app/Activity;Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method private static final setupSubscriptionButton$updateUi$startPlan$lambda$3(Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;ZLjava/lang/String;)Lkotlin/Unit;
    .locals 10

    const/4 v0, 0x1

    if-eqz p9, :cond_0

    .line 2111
    move-object/from16 v1, p9

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_0
    if-eqz p8, :cond_2

    const/4 v9, 0x1

    move-object v8, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    .line 2114
    invoke-static/range {v2 .. v9}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton$updateUi(Landroid/widget/Button;Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/gunes/tv/BillingManager;Landroid/content/Context;Z)V

    .line 2115
    instance-of p0, p1, Lcom/gunes/tv/MainActivity;

    if-eqz p0, :cond_1

    check-cast p1, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 2116
    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivity;->setAdsDisabled$app_release(Z)V

    .line 2119
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupThemeSelection()V
    .locals 3

    .line 452
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment;->PREFS_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 453
    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment;->THEME_KEY:Ljava/lang/String;

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 454
    invoke-direct {p0, v1}, Lcom/gunes/tv/SettingsFragment;->updateThemeButtonText(I)V

    .line 456
    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment;->btnThemeSelect:Landroid/widget/Button;

    if-nez v1, :cond_0

    const-string v1, "btnThemeSelect"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda27;

    invoke-direct {v2, v0, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda27;-><init>(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupThemeSelection$lambda$0(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 1

    .line 457
    iget-object p2, p1, Lcom/gunes/tv/SettingsFragment;->THEME_KEY:Ljava/lang/String;

    const/4 v0, -0x1

    invoke-interface {p0, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 458
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p1, p2, p0}, Lcom/gunes/tv/SettingsFragment;->showThemeDialog(ILandroid/content/SharedPreferences;)V

    return-void
.end method

.method private final shareBackupFile(Ljava/io/File;)V
    .locals 3

    .line 718
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 719
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".fileprovider"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 717
    invoke-static {v0, v1, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 722
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 723
    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 724
    const-string v1, "android.intent.extra.STREAM"

    check-cast p1, Landroid/os/Parcelable;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 725
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 727
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_share_title:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 730
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 731
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_share_error_format:I

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    .line 729
    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 733
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showAdvancedColorCustomizationList()V
    .locals 10

    .line 1153
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1154
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationCatalog;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationCatalog;

    invoke-virtual {v1}, Lcom/gunes/tv/AppColorCustomizationCatalog;->getSettings()Ljava/util/List;

    move-result-object v1

    .line 1155
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 2218
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 2219
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 2220
    check-cast v4, Lcom/gunes/tv/AppColorSetting;

    .line 1156
    sget-object v6, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4}, Lcom/gunes/tv/AppColorSetting;->getKey()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Lcom/gunes/tv/AppColors;->defaultForCustomization(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    .line 1157
    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColorSetting;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 1158
    new-instance v7, Landroid/text/SpannableString;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\u25a0 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-direct {v7, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 1160
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v4, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v6, 0x1

    const/16 v8, 0x21

    .line 1159
    invoke-virtual {v7, v4, v5, v6, v8}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 1165
    check-cast v7, Ljava/lang/CharSequence;

    .line 2220
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2221
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 2218
    check-cast v3, Ljava/util/Collection;

    .line 1166
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    .line 1167
    sget v3, Lcom/gunes/tv/R$string;->settings_advanced_color_reset_all:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1169
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1170
    sget v0, Lcom/gunes/tv/R$string;->settings_advanced_color_title:I

    invoke-virtual {v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1171
    check-cast v2, Ljava/util/Collection;

    .line 2223
    new-array v3, v5, [Ljava/lang/CharSequence;

    invoke-interface {v2, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    .line 1171
    new-instance v3, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda43;

    invoke-direct {v3, v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda43;-><init>(Ljava/util/List;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1178
    sget v1, Lcom/gunes/tv/R$string;->common_close:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1179
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showAdvancedColorCustomizationList$lambda$1(Ljava/util/List;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1172
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    if-ne p3, p2, :cond_0

    .line 1173
    invoke-direct {p1}, Lcom/gunes/tv/SettingsFragment;->showResetAllCustomColorsDialog()V

    return-void

    .line 1175
    :cond_0
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AppColorSetting;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor(Lcom/gunes/tv/AppColorSetting;)V

    return-void
.end method

.method private final showBackupError(Ljava/lang/Throwable;)V
    .locals 2

    .line 1144
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    :cond_1
    sget p1, Lcom/gunes/tv/R$string;->common_error:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1146
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 1147
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_error:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    .line 1145
    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1149
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showBackupPasswordDialog(ZLkotlin/jvm/functions/Function1;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 741
    new-instance v0, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x81

    .line 742
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    if-eqz p1, :cond_0

    .line 744
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_password_protect_hint:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_0

    .line 746
    :cond_0
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_password_enter_hint:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 743
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 749
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 750
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 751
    invoke-direct {p0, v2}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 752
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p1, :cond_1

    .line 756
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_password_protect_title:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 758
    :cond_1
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_password_enter_title:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 755
    :goto_1
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    move-object v4, v3

    goto :goto_2

    .line 761
    :cond_2
    sget v4, Lcom/gunes/tv/R$string;->settings_backup_password_enter_message:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 763
    :goto_2
    new-instance v5, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 764
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v5, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    if-eqz v4, :cond_3

    .line 765
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 766
    :cond_3
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz p1, :cond_4

    .line 767
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_export:I

    goto :goto_3

    :cond_4
    sget p1, Lcom/gunes/tv/R$string;->settings_backup_import:I

    :goto_3
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda49;

    invoke-direct {v2, v0, p2}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda49;-><init>(Landroid/widget/EditText;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 771
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p1, p2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 772
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showBackupPasswordDialog$lambda$3(Landroid/widget/EditText;Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 768
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    const/4 p2, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, p2

    .line 769
    :goto_0
    move-object p3, p0

    check-cast p3, Ljava/lang/CharSequence;

    if-eqz p3, :cond_2

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move-object p2, p0

    :cond_2
    :goto_1
    invoke-interface {p1, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final showBackupProgress(Ljava/lang/String;)V
    .locals 6

    .line 1105
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->hideBackupProgress()V

    .line 1107
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1108
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1109
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 1110
    invoke-direct {p0, v2}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1112
    new-instance v2, Landroid/widget/ProgressBar;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    check-cast v2, Landroid/view/View;

    .line 1113
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 1111
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1119
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1120
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 1121
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 p1, 0x11

    .line 1122
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1119
    check-cast v1, Landroid/view/View;

    .line 1124
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    .line 1118
    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1131
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1132
    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1133
    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1134
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 1135
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 1131
    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment;->backupProgressDialog:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private final showBackupSectionPicker(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v4, p0

    .line 916
    invoke-virtual {v4}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    const-string/jumbo v0, "requireContext(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 917
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 919
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 920
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41c00000    # 24.0f

    .line 921
    invoke-direct {v4, v5}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {v4, v7}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v7

    invoke-direct {v4, v5}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v5

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v4, v8}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v9

    invoke-virtual {v0, v6, v7, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 925
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 926
    move-object/from16 v6, p2

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 927
    invoke-direct {v4, v8}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v7, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 925
    check-cast v5, Landroid/view/View;

    .line 929
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    .line 924
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 935
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v3}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 936
    sget v6, Lcom/gunes/tv/R$string;->settings_backup_select_all:I

    invoke-virtual {v4, v6}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 937
    invoke-direct {v4, v6}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v6

    invoke-virtual {v5, v7, v7, v7, v6}, Landroid/widget/CheckBox;->setPadding(IIII)V

    .line 940
    move-object v6, v5

    check-cast v6, Landroid/view/View;

    .line 941
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    .line 939
    invoke-virtual {v0, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v6, p4

    .line 947
    invoke-direct {v4, v6}, Lcom/gunes/tv/SettingsFragment;->sectionsInDisplayOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 2211
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/BackupSection;

    .line 948
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 949
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v12, 0x41200000    # 10.0f

    .line 950
    invoke-direct {v4, v12}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v12

    invoke-virtual {v11, v7, v7, v7, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 952
    new-instance v12, Landroid/widget/CheckBox;

    invoke-direct {v12, v3}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 953
    invoke-direct {v4, v10}, Lcom/gunes/tv/SettingsFragment;->getBackupSectionTitleRes(Lcom/gunes/tv/BackupSection;)I

    move-result v13

    invoke-virtual {v4, v13}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v12, v13}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 954
    invoke-virtual {v12, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 956
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 957
    invoke-direct {v4, v10}, Lcom/gunes/tv/SettingsFragment;->getBackupSectionDescriptionRes(Lcom/gunes/tv/BackupSection;)I

    move-result v14

    invoke-virtual {v4, v14}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v14, 0x42000000    # 32.0f

    .line 958
    invoke-direct {v4, v14}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v14

    invoke-virtual {v13, v14, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 962
    move-object v14, v12

    check-cast v14, Landroid/view/View;

    .line 963
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v15, Landroid/view/ViewGroup$LayoutParams;

    .line 961
    invoke-virtual {v11, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    check-cast v13, Landroid/view/View;

    .line 970
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v14, Landroid/view/ViewGroup$LayoutParams;

    .line 968
    invoke-virtual {v11, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    check-cast v11, Landroid/view/View;

    .line 977
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v13, Landroid/view/ViewGroup$LayoutParams;

    .line 975
    invoke-virtual {v0, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 983
    move-object v11, v2

    check-cast v11, Ljava/util/Map;

    invoke-interface {v11, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 986
    :cond_0
    new-instance v1, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 995
    new-instance v6, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda46;

    invoke-direct {v6, v1, v2}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda46;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/LinkedHashMap;)V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1002
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    const-string v7, "<get-values>(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Iterable;

    .line 2213
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    .line 1003
    new-instance v8, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda47;

    invoke-direct {v8, v1, v5, v2}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda47;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;)V

    invoke-virtual {v7, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    goto :goto_1

    .line 1007
    :cond_1
    invoke-static {v1, v5, v2}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker$syncSelectAllState(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;)V

    .line 1009
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1010
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1011
    move-object/from16 v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v0, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1012
    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1013
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1014
    move-object/from16 v1, p3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1015
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    const-string v0, "create(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1017
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda48;

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda48;-><init>(Landroidx/appcompat/app/AlertDialog;Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1036
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showBackupSectionPicker$lambda$5(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/LinkedHashMap;Landroid/widget/CompoundButton;Z)V
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 996
    iget-boolean p2, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x1

    .line 997
    iput-boolean p2, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 998
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    const-string p2, "<get-values>(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 2278
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    .line 998
    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 999
    iput-boolean p1, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return-void
.end method

.method private static final showBackupSectionPicker$lambda$6$0(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;Landroid/widget/CompoundButton;Z)V
    .locals 0

    const-string p4, "<unused var>"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1004
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment;->showBackupSectionPicker$syncSelectAllState(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;)V

    return-void
.end method

.method private static final showBackupSectionPicker$lambda$8(Landroidx/appcompat/app/AlertDialog;Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;)V
    .locals 6

    const/4 p5, -0x1

    .line 1018
    invoke-virtual {p0, p5}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p5

    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda44;

    move-object v4, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda44;-><init>(Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroidx/appcompat/app/AlertDialog;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p5, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final showBackupSectionPicker$lambda$8$0(Ljava/util/LinkedHashMap;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroidx/appcompat/app/AlertDialog;Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 2

    .line 1019
    check-cast p0, Ljava/util/Map;

    .line 2280
    new-instance p5, Ljava/util/LinkedHashMap;

    invoke-direct {p5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2281
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2282
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 1020
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2283
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p5, v1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2286
    :cond_1
    check-cast p5, Ljava/util/Map;

    .line 1021
    invoke-interface {p5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1022
    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    .line 1023
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_2

    .line 1026
    sget p0, Lcom/gunes/tv/R$string;->settings_backup_select_at_least_one:I

    invoke-virtual {p2, p0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 1024
    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1028
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1031
    :cond_2
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1032
    invoke-interface {p4, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final showBackupSectionPicker$syncSelectAllState(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/CheckBox;Ljava/util/LinkedHashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroid/widget/CheckBox;",
            "Ljava/util/LinkedHashMap<",
            "Lcom/gunes/tv/BackupSection;",
            "Landroid/widget/CheckBox;",
            ">;)V"
        }
    .end annotation

    .line 989
    iget-boolean v0, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 990
    iput-boolean v0, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 991
    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p2

    const-string v1, "<get-values>(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Iterable;

    .line 2275
    move-object v1, p2

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2276
    :cond_1
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 991
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-nez v1, :cond_2

    move v0, v2

    :cond_3
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 992
    iput-boolean v2, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return-void
.end method

.method private final showDnsTestWebView()V
    .locals 3

    .line 267
    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 269
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 270
    new-instance v1, Landroid/webkit/WebViewClient;

    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 271
    const-string v1, "https://browserleaks.com/dns"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 275
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 276
    sget v2, Lcom/gunes/tv/R$string;->settings_dns_test_title:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 277
    check-cast v0, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 278
    sget v1, Lcom/gunes/tv/R$string;->common_close:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 279
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private final showEarlyAccessDialog()V
    .locals 6

    .line 2142
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2143
    :cond_0
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$layout;->dialog_early_access:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 2144
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2145
    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 2146
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v2

    const-string v3, "create(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2148
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1

    const v4, 0x106000d

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 2150
    :cond_1
    sget v3, Lcom/gunes/tv/R$id;->btn_step_join_group:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 2151
    sget v4, Lcom/gunes/tv/R$id;->btn_step_join_playstore:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 2152
    sget v5, Lcom/gunes/tv/R$id;->btn_dialog_close:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    if-eqz v3, :cond_2

    .line 2154
    new-instance v5, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda40;

    invoke-direct {v5, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda40;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    if-eqz v4, :cond_3

    .line 2158
    new-instance v3, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda41;

    invoke-direct {v3, p0, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda41;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    if-eqz v1, :cond_4

    .line 2162
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda42;

    invoke-direct {v0, v2}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda42;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2166
    :cond_4
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showEarlyAccessDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 2155
    const-string p1, "https://groups.google.com/g/gunestv-beta"

    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private static final showEarlyAccessDialog$lambda$1(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 2159
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "https://play.google.com/apps/testing/"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private static final showEarlyAccessDialog$lambda$2(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 2163
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private final showFeedbackEmailAppPicker(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 8

    .line 1762
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getFeedbackTargetApps()Ljava/util/List;

    move-result-object v2

    .line 1763
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1765
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    .line 1766
    sget p2, Lcom/gunes/tv/R$string;->settings_email_app_not_found:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    .line 1764
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1768
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1772
    :cond_0
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .line 2232
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 2233
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 2234
    check-cast v4, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;

    .line 1772
    invoke-virtual {v4}, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;->getLabel()Ljava/lang/String;

    move-result-object v4

    .line 2234
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2235
    :cond_1
    check-cast v3, Ljava/util/List;

    .line 2232
    check-cast v3, Ljava/util/Collection;

    .line 2237
    new-array v0, v1, [Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 1772
    check-cast v0, [Ljava/lang/String;

    .line 1773
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1774
    sget v3, Lcom/gunes/tv/R$string;->settings_feedback_chooser_title:I

    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v6

    .line 1775
    move-object v7, v0

    check-cast v7, [Ljava/lang/CharSequence;

    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda20;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v6, v7, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1783
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1784
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showFeedbackEmailAppPicker$lambda$1(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1777
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;

    .line 1776
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SettingsFragment;->launchFeedbackTargetApp(Lcom/gunes/tv/SettingsFragment$FeedbackTargetApp;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    return-void
.end method

.method private final showImportCompletedDialog(Lcom/gunes/tv/BackupImportResult;)V
    .locals 5

    .line 1074
    invoke-virtual {p1}, Lcom/gunes/tv/BackupImportResult;->getRestoreMode()Lcom/gunes/tv/RestoreMode;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/RestoreMode;->MERGE:Lcom/gunes/tv/RestoreMode;

    const-string v2, ")"

    const-string v3, " ("

    if-ne v0, v1, :cond_0

    .line 1075
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_mode_merge:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1077
    :cond_0
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_mode_overwrite:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1079
    :goto_0
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1080
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_restart_title:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1083
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_import_success:I

    .line 1084
    invoke-virtual {p1}, Lcom/gunes/tv/BackupImportResult;->getPreferenceFileCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1085
    invoke-virtual {p1}, Lcom/gunes/tv/BackupImportResult;->getVodSourceCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1086
    invoke-virtual {p1}, Lcom/gunes/tv/BackupImportResult;->getRestoredFileCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v3, v4, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 1082
    invoke-virtual {p0, v2, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1087
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_restart_message:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 1081
    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 1089
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1090
    sget v0, Lcom/gunes/tv/R$string;->settings_backup_restart_now:I

    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda50;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1093
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showImportCompletedDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1091
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->restartApplication()V

    return-void
.end method

.method private final showInstallDialog()V
    .locals 3

    .line 1683
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1684
    sget v1, Lcom/gunes/tv/R$string;->settings_install_required_title:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1685
    sget v1, Lcom/gunes/tv/R$string;->settings_install_required_message:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1686
    sget v1, Lcom/gunes/tv/R$string;->settings_download:I

    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1698
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1699
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showInstallDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1687
    const-string p1, "android.intent.action.VIEW"

    .line 1689
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "market://details?id=app.sundnsguard"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1692
    :catch_0
    :try_start_1
    new-instance p2, Landroid/content/Intent;

    const-string v0, "https://play.google.com/store/apps/details?id=app.sundnsguard"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 1694
    :catch_1
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->settings_market_not_found:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x1

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private final showKeyboardTypeDialog()V
    .locals 4

    .line 471
    sget v0, Lcom/gunes/tv/R$string;->settings_keyboard_type_app:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 472
    sget v1, Lcom/gunes/tv/R$string;->settings_keyboard_type_system:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 474
    sget-object v1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v3, "requireContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SearchKeyboardPreference;->getKeyboardType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 475
    const-string/jumbo v2, "system"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    .line 477
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 478
    sget v3, Lcom/gunes/tv/R$string;->settings_keyboard_type_title:I

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 479
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v2, v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 485
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showKeyboardTypeDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 480
    const-string/jumbo p2, "system"

    goto :goto_0

    :cond_0
    const-string p2, "app"

    .line 481
    :goto_0
    sget-object v0, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, p2}, Lcom/gunes/tv/SearchKeyboardPreference;->setKeyboardType(Landroid/content/Context;Ljava/lang/String;)V

    .line 482
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->updateKeyboardButtonText()V

    .line 483
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private final showLanguageDialog()V
    .locals 20

    move-object/from16 v0, p0

    .line 373
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 375
    sget v2, Lcom/gunes/tv/R$string;->settings_language_system:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 376
    sget v2, Lcom/gunes/tv/R$string;->settings_language_turkish:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 377
    sget v2, Lcom/gunes/tv/R$string;->settings_language_english:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 378
    sget v2, Lcom/gunes/tv/R$string;->settings_language_french:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 379
    sget v2, Lcom/gunes/tv/R$string;->settings_language_german:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 380
    sget v2, Lcom/gunes/tv/R$string;->settings_language_spanish:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 381
    sget v2, Lcom/gunes/tv/R$string;->settings_language_italian:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 382
    sget v2, Lcom/gunes/tv/R$string;->settings_language_portuguese:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 383
    sget v2, Lcom/gunes/tv/R$string;->settings_language_swedish:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 384
    sget v2, Lcom/gunes/tv/R$string;->settings_language_bulgarian:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 385
    sget v2, Lcom/gunes/tv/R$string;->settings_language_romanian:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 386
    sget v2, Lcom/gunes/tv/R$string;->settings_language_dutch:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 387
    sget v2, Lcom/gunes/tv/R$string;->settings_language_greek:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 388
    sget v2, Lcom/gunes/tv/R$string;->settings_language_japanese:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 389
    sget v2, Lcom/gunes/tv/R$string;->settings_language_russian:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v17

    .line 390
    sget v2, Lcom/gunes/tv/R$string;->settings_language_azerbaijani:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 391
    sget v2, Lcom/gunes/tv/R$string;->settings_language_georgian:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v19

    filled-new-array/range {v3 .. v19}, [Ljava/lang/String;

    move-result-object v2

    .line 409
    const-string v18, "az"

    .line 410
    const-string v19, "ka"

    const-string/jumbo v3, "system"

    const-string/jumbo v4, "tr"

    const-string v5, "en"

    const-string v6, "fr"

    const-string v7, "de"

    const-string v8, "es"

    const-string v9, "it"

    const-string/jumbo v10, "pt"

    const-string/jumbo v11, "sv"

    const-string v12, "bg"

    const-string/jumbo v13, "ro"

    const-string v14, "nl"

    const-string v15, "el"

    const-string v16, "ja"

    const-string/jumbo v17, "ru"

    filled-new-array/range {v3 .. v19}, [Ljava/lang/String;

    move-result-object v3

    .line 412
    sget-object v4, Lcom/gunes/tv/AppLanguageManager;->INSTANCE:Lcom/gunes/tv/AppLanguageManager;

    invoke-virtual {v4, v1}, Lcom/gunes/tv/AppLanguageManager;->getSavedLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 413
    invoke-static {v3, v4}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    const/4 v6, 0x0

    if-ltz v5, :cond_0

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 415
    :goto_1
    new-instance v5, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v5, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 416
    sget v7, Lcom/gunes/tv/R$string;->settings_language_dialog_title:I

    invoke-virtual {v5, v7}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v5

    .line 417
    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v7, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda32;

    invoke-direct {v7, v3, v1, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda32;-><init>([Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v5, v2, v4, v7}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 424
    sget v2, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {v1, v2, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 425
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showLanguageDialog$lambda$1([Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 1

    if-ltz p4, :cond_0

    .line 418
    array-length v0, p0

    if-ge p4, v0, :cond_0

    aget-object p0, p0, p4

    goto :goto_0

    :cond_0
    const-string/jumbo p0, "system"

    .line 419
    :goto_0
    sget-object p4, Lcom/gunes/tv/AppLanguageManager;->INSTANCE:Lcom/gunes/tv/AppLanguageManager;

    const/4 v0, 0x1

    invoke-virtual {p4, p1, p0, v0}, Lcom/gunes/tv/AppLanguageManager;->applyLanguage(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 420
    invoke-direct {p2, p0}, Lcom/gunes/tv/SettingsFragment;->updateLanguageButtonText(Ljava/lang/String;)V

    .line 421
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    .line 422
    invoke-virtual {p2}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->recreate()V

    return-void
.end method

.method private final showLocalBackupImportPicker()V
    .locals 5

    .line 565
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getBackupManager()Lcom/gunes/tv/AppBackupManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/AppBackupManager;->listLocalBackupFiles()Ljava/util/List;

    move-result-object v0

    .line 566
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 567
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 568
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_local_import_title:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 571
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_local_import_empty:I

    .line 572
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->getBackupManager()Lcom/gunes/tv/AppBackupManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/AppBackupManager;->getLocalBackupDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 570
    invoke-virtual {p0, v1, v3}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 569
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 575
    sget v1, Lcom/gunes/tv/R$string;->common_close:I

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 576
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 580
    :cond_0
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .line 2202
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 2203
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 2204
    check-cast v4, Ljava/io/File;

    .line 580
    invoke-direct {p0, v4}, Lcom/gunes/tv/SettingsFragment;->buildLocalBackupListLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 2204
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2205
    :cond_1
    check-cast v3, Ljava/util/List;

    .line 2202
    check-cast v3, Ljava/util/Collection;

    const/4 v1, 0x0

    .line 2207
    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v3, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 580
    check-cast v1, [Ljava/lang/String;

    .line 581
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 582
    sget v4, Lcom/gunes/tv/R$string;->settings_backup_local_import_title:I

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 583
    sget v4, Lcom/gunes/tv/R$string;->settings_backup_local_import_message:I

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 584
    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v4, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda45;

    invoke-direct {v4, p0, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda45;-><init>(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;)V

    invoke-virtual {v3, v1, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 587
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 588
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showLocalBackupImportPicker$lambda$0(Lcom/gunes/tv/SettingsFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 585
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const-string p2, "fromFile(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->prepareBackupImport(Landroid/net/Uri;)V

    return-void
.end method

.method private final showResetAllCustomColorsDialog()V
    .locals 3

    .line 1545
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1546
    sget v1, Lcom/gunes/tv/R$string;->settings_advanced_color_reset_all:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1547
    sget v1, Lcom/gunes/tv/R$string;->settings_advanced_color_reset_confirm:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1548
    sget v1, Lcom/gunes/tv/R$string;->settings_reset:I

    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1552
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1553
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showResetAllCustomColorsDialog$lambda$0(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1549
    sget-object p1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    const-string/jumbo v0, "requireContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->clearAll(Landroid/content/Context;)V

    .line 1550
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->recreate()V

    return-void
.end method

.method private final showSingleColorEditor(Lcom/gunes/tv/AppColorSetting;)V
    .locals 22

    move-object/from16 v5, p0

    .line 1183
    invoke-virtual {v5}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v9

    const-string/jumbo v0, "requireContext(...)"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v10, p1

    .line 1184
    invoke-virtual {v10, v9}, Lcom/gunes/tv/AppColorSetting;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    .line 1185
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v10}, Lcom/gunes/tv/AppColorSetting;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Lcom/gunes/tv/AppColors;->defaultForCustomization(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 1186
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    iput v1, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v1, 0x3

    .line 1187
    new-array v1, v1, [F

    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 1189
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1190
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 1192
    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x42600000    # 56.0f

    mul-float/2addr v6, v7

    float-to-int v6, v6

    const/4 v12, -0x1

    .line 1190
    invoke-direct {v4, v12, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1194
    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v13, 0x41400000    # 12.0f

    mul-float/2addr v6, v13

    float-to-int v6, v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1193
    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    .line 1190
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1196
    invoke-virtual {v3, v0}, Landroid/view/View;->setBackgroundColor(I)V

    move-object v4, v1

    .line 1199
    new-instance v1, Lcom/gunes/tv/TouchColorGridView;

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-direct {v1, v9, v6, v7, v6}, Lcom/gunes/tv/TouchColorGridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1200
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v8

    invoke-virtual {v1, v8}, Lcom/gunes/tv/TouchColorGridView;->setId(I)V

    .line 1201
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x435c0000    # 220.0f

    .line 1203
    invoke-direct {v5, v14}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v14

    .line 1201
    invoke-direct {v8, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1205
    invoke-direct {v5, v13}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1204
    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    .line 1201
    invoke-virtual {v1, v8}, Lcom/gunes/tv/TouchColorGridView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v14, 0x0

    .line 1207
    invoke-static {v1, v0, v14, v7, v6}, Lcom/gunes/tv/TouchColorGridView;->setColor$default(Lcom/gunes/tv/TouchColorGridView;IZILjava/lang/Object;)V

    .line 1210
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1211
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v9}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41600000    # 14.0f

    .line 1212
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1214
    sget v7, Lcom/gunes/tv/R$string;->settings_color_selected_hex_format:I

    .line 1215
    sget-object v8, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-virtual {v8, v0}, Lcom/gunes/tv/AppColorCustomizationPrefs;->formatHex(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1213
    invoke-virtual {v5, v7, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41000000    # 8.0f

    .line 1217
    invoke-direct {v5, v15}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v0

    invoke-virtual {v6, v14, v14, v14, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1220
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1221
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0, v9}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41500000    # 13.0f

    .line 1222
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1223
    sget v0, Lcom/gunes/tv/R$string;->settings_color_hue:I

    invoke-virtual {v5, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1226
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, v9}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1227
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v0, v13}, Landroid/widget/SeekBar;->setId(I)V

    const/16 v13, 0x168

    .line 1228
    invoke-virtual {v0, v13}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1229
    aget v4, v4, v14

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-static {v4, v14, v13}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    move-object v4, v6

    .line 1232
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1233
    sget-object v13, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v13, v9}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1234
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1236
    sget v13, Lcom/gunes/tv/R$string;->settings_color_alpha_percent:I

    .line 1237
    iget v12, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    int-to-float v12, v12

    const/high16 v16, 0x437f0000    # 255.0f

    div-float v12, v12, v16

    const/high16 v16, 0x42c80000    # 100.0f

    mul-float v12, v12, v16

    invoke-static {v12}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    .line 1235
    invoke-virtual {v5, v13, v12}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1241
    new-instance v12, Landroid/widget/SeekBar;

    invoke-direct {v12, v9}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1242
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/widget/SeekBar;->setId(I)V

    const/16 v13, 0xff

    .line 1243
    invoke-virtual {v12, v13}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1244
    iget v13, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v12, v13}, Landroid/widget/SeekBar;->setProgress(I)V

    move-object v13, v0

    .line 1260
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda10;

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

    invoke-virtual {v1, v0}, Lcom/gunes/tv/TouchColorGridView;->setOnColorChanged(Lkotlin/jvm/functions/Function1;)V

    .line 1262
    new-instance v0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$2;

    invoke-direct {v0, v1}, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$2;-><init>(Lcom/gunes/tv/TouchColorGridView;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v13, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1270
    new-instance v0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/TouchColorGridView;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

    move-object/from16 v21, v2

    move-object v2, v1

    move-object/from16 v1, v21

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v12, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1279
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda11;-><init>()V

    .line 1293
    invoke-virtual {v1, v0}, Lcom/gunes/tv/TouchColorGridView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1294
    invoke-virtual {v13, v0}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1295
    invoke-virtual {v12, v0}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1297
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1298
    sget-object v14, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v14, v9}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1299
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1300
    sget v8, Lcom/gunes/tv/R$string;->settings_color_presets:I

    invoke-virtual {v5, v8}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1301
    invoke-direct {v5, v15}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v8

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v5, v14}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v14

    move/from16 v17, v15

    const/4 v15, 0x0

    invoke-virtual {v0, v15, v8, v15, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v8, v0

    .line 1304
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda12;

    move-object/from16 v21, v5

    move-object v5, v3

    move-object v3, v12

    move-object v12, v7

    move-object/from16 v7, v21

    move-object/from16 v21, v6

    move-object v6, v4

    move-object v4, v13

    move-object v13, v8

    move-object/from16 v8, v21

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

    move-object v8, v0

    move-object v0, v4

    move-object v4, v6

    move-object/from16 v6, v21

    move-object/from16 v21, v7

    move-object v7, v3

    move-object v3, v5

    move-object/from16 v5, v21

    invoke-direct {v5, v9, v8}, Lcom/gunes/tv/SettingsFragment;->createPresetColorGrid(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)Landroid/widget/GridLayout;

    move-result-object v8

    .line 1311
    invoke-virtual {v8, v15}, Landroid/widget/GridLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    .line 1313
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v18, v2

    const/4 v2, 0x1

    .line 1314
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1315
    invoke-virtual {v15}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v19, 0x41a00000    # 20.0f

    mul-float v2, v2, v19

    float-to-int v2, v2

    .line 1316
    invoke-virtual {v15}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v19

    move-object/from16 v20, v4

    invoke-virtual/range {v19 .. v19}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float v4, v4, v17

    float-to-int v4, v4

    move-object/from16 v19, v6

    const/4 v6, 0x0

    .line 1317
    invoke-virtual {v15, v2, v4, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1318
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1319
    move-object/from16 v6, v20

    check-cast v6, Landroid/view/View;

    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1320
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1321
    move-object v2, v12

    check-cast v2, Landroid/view/View;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1322
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1323
    move-object/from16 v6, v19

    check-cast v6, Landroid/view/View;

    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1324
    move-object v12, v7

    check-cast v12, Landroid/view/View;

    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1325
    move-object v2, v13

    check-cast v2, Landroid/view/View;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1326
    move-object v2, v8

    check-cast v2, Landroid/view/View;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1329
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 1330
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1332
    check-cast v15, Landroid/view/View;

    .line 1333
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x2

    const/4 v6, -0x1

    invoke-direct {v3, v6, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1331
    invoke-virtual {v2, v15, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1340
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    .line 1341
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x800005

    .line 1342
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 1343
    invoke-direct {v5, v4}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v6

    move/from16 v12, v17

    invoke-direct {v5, v12}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v13

    invoke-direct {v5, v4}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v4

    invoke-direct {v5, v12}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result v12

    invoke-virtual {v3, v6, v13, v4, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1346
    new-instance v12, Landroid/widget/Button;

    invoke-direct {v12, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1347
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v12, v4}, Landroid/widget/Button;->setId(I)V

    .line 1348
    sget v4, Lcom/gunes/tv/R$string;->common_save:I

    invoke-virtual {v5, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v12, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1349
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v9}, Lcom/gunes/tv/AppColors;->categoryActionText(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v12, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 1351
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v9}, Lcom/gunes/tv/AppColors;->categoryActionActiveBackground(Landroid/content/Context;)I

    move-result v4

    .line 1350
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    const/4 v15, 0x0

    .line 1353
    invoke-virtual {v12, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1356
    new-instance v13, Landroid/widget/Button;

    invoke-direct {v13, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1357
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v13, v4}, Landroid/widget/Button;->setId(I)V

    .line 1358
    sget v4, Lcom/gunes/tv/R$string;->common_default:I

    invoke-virtual {v5, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v13, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1359
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v9}, Lcom/gunes/tv/AppColors;->categoryActionText(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v13, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 1361
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v9}, Lcom/gunes/tv/AppColors;->categoryActionInactiveBackground(Landroid/content/Context;)I

    move-result v4

    .line 1360
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    const/4 v15, 0x0

    .line 1363
    invoke-virtual {v13, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1366
    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1367
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v15, v4}, Landroid/widget/Button;->setId(I)V

    .line 1368
    sget v4, Lcom/gunes/tv/R$string;->common_back:I

    invoke-virtual {v5, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v15, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1369
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v9}, Lcom/gunes/tv/AppColors;->categoryActionText(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v15, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 1371
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v9}, Lcom/gunes/tv/AppColors;->categoryActionInactiveBackground(Landroid/content/Context;)I

    move-result v4

    .line 1370
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v15, v4}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    const/4 v6, 0x0

    .line 1373
    invoke-virtual {v15, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1376
    invoke-virtual {v15}, Landroid/widget/Button;->getId()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/gunes/tv/TouchColorGridView;->setNextFocusUpId(I)V

    .line 1377
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getId()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/gunes/tv/TouchColorGridView;->setNextFocusDownId(I)V

    .line 1378
    invoke-virtual {v1}, Lcom/gunes/tv/TouchColorGridView;->getId()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setNextFocusUpId(I)V

    .line 1379
    invoke-virtual {v7}, Landroid/widget/SeekBar;->getId()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setNextFocusDownId(I)V

    .line 1380
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getId()I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/SeekBar;->setNextFocusUpId(I)V

    .line 1381
    filled-new-array {v15, v13, v12}, [Landroid/widget/Button;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2224
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 1382
    invoke-virtual {v1}, Lcom/gunes/tv/TouchColorGridView;->getId()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setNextFocusDownId(I)V

    goto :goto_0

    :cond_0
    if-eqz v14, :cond_2

    .line 1384
    invoke-virtual {v14}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v6, -0x1

    if-eq v0, v6, :cond_2

    .line 1385
    invoke-virtual {v14}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/SeekBar;->setNextFocusDownId(I)V

    .line 1386
    invoke-virtual {v8}, Landroid/widget/GridLayout;->getChildCount()I

    move-result v0

    invoke-virtual {v8}, Landroid/widget/GridLayout;->getColumnCount()I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_2

    .line 1388
    invoke-virtual {v8, v4}, Landroid/widget/GridLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v7}, Landroid/widget/SeekBar;->getId()I

    move-result v14

    invoke-virtual {v6, v14}, Landroid/view/View;->setNextFocusUpId(I)V

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1399
    :cond_2
    move-object v0, v15

    check-cast v0, Landroid/view/View;

    invoke-static {v5}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$actionLp(Lcom/gunes/tv/SettingsFragment;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1400
    move-object v0, v13

    check-cast v0, Landroid/view/View;

    invoke-static {v5}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$actionLp(Lcom/gunes/tv/SettingsFragment;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1401
    move-object v0, v12

    check-cast v0, Landroid/view/View;

    invoke-static {v5}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$actionLp(Lcom/gunes/tv/SettingsFragment;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1403
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1404
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1405
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1407
    check-cast v2, Landroid/view/View;

    .line 1408
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    const/4 v7, 0x0

    invoke-direct {v3, v6, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 1406
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1416
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v9}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1417
    move-object v3, v11

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 1418
    sget v3, Lcom/gunes/tv/R$string;->settings_color_picker_description_format:I

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 1419
    check-cast v0, Landroid/view/View;

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1420
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v4

    const-string v0, "create(...)"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1422
    new-instance v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 1424
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda13;

    move-object v6, v4

    move-object v7, v5

    move-object v4, v10

    move-object/from16 v2, v18

    move-object v5, v3

    move-object v3, v9

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;)V

    move-object v1, v3

    move-object v3, v5

    move-object v4, v6

    invoke-virtual {v12, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1432
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda14;

    move-object/from16 v5, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda14;-><init>(Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v13, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1439
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda15;

    invoke-direct {v0, v4}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda15;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v15, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1443
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda16;

    invoke-direct {v0, v3, v5}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda16;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v4, v0}, Landroidx/appcompat/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1453
    new-instance v0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda17;

    invoke-direct {v0, v15}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda17;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v4, v0}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1457
    invoke-virtual {v4}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showSingleColorEditor$actionLp(Lcom/gunes/tv/SettingsFragment;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 1393
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 1396
    invoke-direct {p0, v1}, Lcom/gunes/tv/SettingsFragment;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    return-object v0
.end method

.method private static final showSingleColorEditor$lambda$11(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;I)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x1

    .line 1305
    invoke-virtual {p0, p8, v0}, Lcom/gunes/tv/TouchColorGridView;->setColor(IZ)V

    .line 1306
    invoke-static {p8}, Landroid/graphics/Color;->alpha(I)I

    move-result p8

    iput p8, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1307
    iget p8, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p2, p8}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1308
    invoke-virtual {p0}, Lcom/gunes/tv/TouchColorGridView;->getHue()F

    move-result p2

    invoke-static {p2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    const/4 p8, 0x0

    const/16 v0, 0x168

    invoke-static {p2, p8, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    move-object p3, p0

    move-object p8, p7

    move-object p7, p6

    move-object p6, p5

    move-object p5, p4

    move-object p4, p1

    .line 1309
    invoke-static/range {p3 .. p8}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$updatePreviewFromPicker(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

    .line 1310
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showSingleColorEditor$lambda$21(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 1425
    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/TouchColorGridView;->getSelectedColor(I)I

    move-result p0

    .line 1426
    sget-object p1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-virtual {p3}, Lcom/gunes/tv/AppColorSetting;->getKey()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3, p0}, Lcom/gunes/tv/AppColorCustomizationPrefs;->setColor(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x0

    .line 1427
    iput-boolean p0, p4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 1428
    invoke-virtual {p5}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1429
    invoke-virtual {p6}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->recreate()V

    return-void
.end method

.method private static final showSingleColorEditor$lambda$22(Landroid/content/Context;Lcom/gunes/tv/AppColorSetting;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/SettingsFragment;Landroid/view/View;)V
    .locals 0

    .line 1433
    sget-object p5, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-virtual {p1}, Lcom/gunes/tv/AppColorSetting;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p0, p1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->clearColor(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 1434
    iput-boolean p0, p2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 1435
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1436
    invoke-virtual {p4}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->recreate()V

    return-void
.end method

.method private static final showSingleColorEditor$lambda$23(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1440
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static final showSingleColorEditor$lambda$24(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1444
    iget-boolean p0, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1445
    invoke-virtual {p1}, Lcom/gunes/tv/SettingsFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda55;

    invoke-direct {p2, p1}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda55;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static final showSingleColorEditor$lambda$24$0(Lcom/gunes/tv/SettingsFragment;)V
    .locals 1

    .line 1446
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1447
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->showAdvancedColorCustomizationList()V

    :cond_0
    return-void
.end method

.method private static final showSingleColorEditor$lambda$25(Landroid/widget/Button;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1454
    new-instance p1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda24;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda24;-><init>(Landroid/widget/Button;)V

    invoke-virtual {p0, p1}, Landroid/widget/Button;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final showSingleColorEditor$lambda$25$0(Landroid/widget/Button;)V
    .locals 0

    .line 1454
    invoke-virtual {p0}, Landroid/widget/Button;->requestFocus()Z

    return-void
.end method

.method private static final showSingleColorEditor$lambda$8(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;I)Lkotlin/Unit;
    .locals 0

    .line 1260
    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor$updatePreviewFromPicker(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showSingleColorEditor$lambda$9(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1280
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v1, :cond_0

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 1287
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 1283
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_2
    :goto_0
    return v0
.end method

.method private static final showSingleColorEditor$updatePreviewFromPicker(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V
    .locals 1

    .line 1248
    iget v0, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/TouchColorGridView;->getSelectedColor(I)I

    move-result p0

    .line 1249
    invoke-virtual {p2, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1251
    sget p2, Lcom/gunes/tv/R$string;->settings_color_selected_hex_format:I

    .line 1252
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-virtual {v0, p0}, Lcom/gunes/tv/AppColorCustomizationPrefs;->formatHex(I)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1250
    invoke-virtual {p4, p2, p0}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1255
    sget p0, Lcom/gunes/tv/R$string;->settings_color_alpha_percent:I

    .line 1256
    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    int-to-float p1, p1

    const/high16 p2, 0x437f0000    # 255.0f

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 1254
    invoke-virtual {p4, p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final showSpeedTestDialog()V
    .locals 3

    .line 284
    new-instance v0, Lcom/gunes/tv/SpeedTestDialog;

    invoke-direct {v0}, Lcom/gunes/tv/SpeedTestDialog;-><init>()V

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "SpeedTestDialog"

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/SpeedTestDialog;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private final showThemeDialog(ILandroid/content/SharedPreferences;)V
    .locals 3

    .line 1558
    sget v0, Lcom/gunes/tv/R$string;->settings_theme_option_system:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1559
    sget v1, Lcom/gunes/tv/R$string;->settings_theme_option_day:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1560
    sget v2, Lcom/gunes/tv/R$string;->settings_theme_option_night:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq p1, v1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 1570
    :cond_1
    :goto_0
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1571
    sget v1, Lcom/gunes/tv/R$string;->settings_theme_select_title:I

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1572
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v1, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda25;

    invoke-direct {v1, p2, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda25;-><init>(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {p1, v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1592
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1593
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showThemeDialog$lambda$0(Landroid/content/SharedPreferences;Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 v0, -0x1

    if-eqz p3, :cond_1

    const/4 v1, 0x1

    if-eq p3, v1, :cond_0

    const/4 v1, 0x2

    if-eq p3, v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1581
    :cond_1
    :goto_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object p3, p1, Lcom/gunes/tv/SettingsFragment;->THEME_KEY:Ljava/lang/String;

    invoke-interface {p0, p3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1584
    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    .line 1586
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 1590
    invoke-virtual {p1}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->recreate()V

    return-void
.end method

.method private final showUsageGuideWebView()V
    .locals 6

    .line 288
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 289
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 292
    new-instance v2, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 293
    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 294
    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 297
    new-instance v1, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 305
    new-instance v3, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;

    invoke-direct {v3, v0, v1, v2, p0}, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;-><init>(Landroid/widget/ProgressBar;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/webkit/WebView;Lcom/gunes/tv/SettingsFragment;)V

    check-cast v3, Landroid/webkit/WebViewClient;

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 326
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 327
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v3, v3

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 328
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    move-object v3, v2

    check-cast v3, Landroid/view/View;

    .line 334
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    .line 332
    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    check-cast v0, Landroid/view/View;

    .line 341
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x11

    invoke-direct {v3, v4, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 339
    invoke-virtual {v1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 350
    sget v3, Lcom/gunes/tv/R$string;->settings_usage_guide_title:I

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 351
    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 352
    sget v1, Lcom/gunes/tv/R$string;->settings_open_in_browser:I

    new-instance v3, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 359
    sget v1, Lcom/gunes/tv/R$string;->common_close:I

    new-instance v3, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda19;

    invoke-direct {v3}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda19;-><init>()V

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 360
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 362
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->USAGE_GUIDE_REMOTE_URL:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private static final showUsageGuideWebView$lambda$3(Lcom/gunes/tv/SettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 354
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->USAGE_GUIDE_REMOTE_URL:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 356
    :catch_0
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->settings_browser_not_found:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final showUsageGuideWebView$lambda$4(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method private static final showUsageGuideWebView$loadFallback(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/webkit/WebView;Lcom/gunes/tv/SettingsFragment;)V
    .locals 1

    .line 299
    iget-boolean v0, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 300
    iput-boolean v0, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 301
    iget-object p0, p2, Lcom/gunes/tv/SettingsFragment;->USAGE_GUIDE_FALLBACK_ASSET_URL:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final showVpnCompatibilityDialog()V
    .locals 3

    .line 1703
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1704
    sget v1, Lcom/gunes/tv/R$string;->settings_vpn_control_unavailable_title:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1705
    sget v1, Lcom/gunes/tv/R$string;->settings_vpn_control_unavailable_message:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1706
    sget v1, Lcom/gunes/tv/R$string;->common_ok:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1707
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private final supportsCreateDocumentPicker()Z
    .locals 2

    .line 604
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 605
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 606
    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 603
    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->canLaunchDocumentIntent(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method private final supportsGetContentPicker()Z
    .locals 2

    .line 622
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 623
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 624
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 621
    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->canLaunchDocumentIntent(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method private final supportsOpenDocumentPicker()Z
    .locals 2

    .line 613
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 614
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 615
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 612
    invoke-direct {p0, v0}, Lcom/gunes/tv/SettingsFragment;->canLaunchDocumentIntent(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method private final updateKeyboardButtonText()V
    .locals 3

    .line 490
    sget-object v0, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SearchKeyboardPreference;->getKeyboardType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 491
    const-string/jumbo v1, "system"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 492
    sget v0, Lcom/gunes/tv/R$string;->settings_keyboard_type_system:I

    goto :goto_0

    .line 494
    :cond_0
    sget v0, Lcom/gunes/tv/R$string;->settings_keyboard_type_app:I

    .line 496
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment;->btnKeyboardSelect:Landroid/widget/Button;

    if-nez v1, :cond_1

    const-string v1, "btnKeyboardSelect"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1
    sget v2, Lcom/gunes/tv/R$string;->settings_keyboard_button_format:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final updateLanguageButtonText(Ljava/lang/String;)V
    .locals 2

    .line 429
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string/jumbo v0, "tr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 430
    :cond_0
    sget p1, Lcom/gunes/tv/R$string;->settings_language_turkish:I

    goto/16 :goto_1

    .line 429
    :sswitch_1
    const-string/jumbo v0, "sv"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    .line 437
    :cond_1
    sget p1, Lcom/gunes/tv/R$string;->settings_language_swedish:I

    goto/16 :goto_1

    .line 429
    :sswitch_2
    const-string/jumbo v0, "ru"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    .line 443
    :cond_2
    sget p1, Lcom/gunes/tv/R$string;->settings_language_russian:I

    goto/16 :goto_1

    .line 429
    :sswitch_3
    const-string/jumbo v0, "ro"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    .line 439
    :cond_3
    sget p1, Lcom/gunes/tv/R$string;->settings_language_romanian:I

    goto/16 :goto_1

    .line 429
    :sswitch_4
    const-string/jumbo v0, "pt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    .line 436
    :cond_4
    sget p1, Lcom/gunes/tv/R$string;->settings_language_portuguese:I

    goto/16 :goto_1

    .line 429
    :sswitch_5
    const-string v0, "nl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    .line 440
    :cond_5
    sget p1, Lcom/gunes/tv/R$string;->settings_language_dutch:I

    goto/16 :goto_1

    .line 429
    :sswitch_6
    const-string v0, "ka"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    .line 445
    :cond_6
    sget p1, Lcom/gunes/tv/R$string;->settings_language_georgian:I

    goto/16 :goto_1

    .line 429
    :sswitch_7
    const-string v0, "ja"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    .line 442
    :cond_7
    sget p1, Lcom/gunes/tv/R$string;->settings_language_japanese:I

    goto/16 :goto_1

    .line 429
    :sswitch_8
    const-string v0, "it"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    .line 435
    :cond_8
    sget p1, Lcom/gunes/tv/R$string;->settings_language_italian:I

    goto :goto_1

    .line 429
    :sswitch_9
    const-string v0, "fr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_0

    .line 432
    :cond_9
    sget p1, Lcom/gunes/tv/R$string;->settings_language_french:I

    goto :goto_1

    .line 429
    :sswitch_a
    const-string v0, "es"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_0

    .line 434
    :cond_a
    sget p1, Lcom/gunes/tv/R$string;->settings_language_spanish:I

    goto :goto_1

    .line 429
    :sswitch_b
    const-string v0, "en"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_0

    .line 431
    :cond_b
    sget p1, Lcom/gunes/tv/R$string;->settings_language_english:I

    goto :goto_1

    .line 429
    :sswitch_c
    const-string v0, "el"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_0

    .line 441
    :cond_c
    sget p1, Lcom/gunes/tv/R$string;->settings_language_greek:I

    goto :goto_1

    .line 429
    :sswitch_d
    const-string v0, "de"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_0

    .line 433
    :cond_d
    sget p1, Lcom/gunes/tv/R$string;->settings_language_german:I

    goto :goto_1

    .line 429
    :sswitch_e
    const-string v0, "bg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_0

    .line 438
    :cond_e
    sget p1, Lcom/gunes/tv/R$string;->settings_language_bulgarian:I

    goto :goto_1

    .line 429
    :sswitch_f
    const-string v0, "az"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_0

    .line 444
    :cond_f
    sget p1, Lcom/gunes/tv/R$string;->settings_language_azerbaijani:I

    goto :goto_1

    .line 446
    :goto_0
    sget p1, Lcom/gunes/tv/R$string;->settings_language_system:I

    .line 448
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnLanguageSelect:Landroid/widget/Button;

    if-nez v0, :cond_10

    const-string v0, "btnLanguageSelect"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_10
    sget v1, Lcom/gunes/tv/R$string;->settings_language_button_format:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0xc39 -> :sswitch_f
        0xc45 -> :sswitch_e
        0xc81 -> :sswitch_d
        0xca7 -> :sswitch_c
        0xca9 -> :sswitch_b
        0xcae -> :sswitch_a
        0xccc -> :sswitch_9
        0xd2b -> :sswitch_8
        0xd37 -> :sswitch_7
        0xd56 -> :sswitch_6
        0xdbe -> :sswitch_5
        0xe04 -> :sswitch_4
        0xe3d -> :sswitch_3
        0xe43 -> :sswitch_2
        0xe63 -> :sswitch_1
        0xe7e -> :sswitch_0
    .end sparse-switch
.end method

.method private final updateThemeButtonText(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 1601
    sget p1, Lcom/gunes/tv/R$string;->settings_theme_option_system:I

    goto :goto_0

    .line 1600
    :cond_0
    sget p1, Lcom/gunes/tv/R$string;->settings_theme_option_night:I

    goto :goto_0

    .line 1599
    :cond_1
    sget p1, Lcom/gunes/tv/R$string;->settings_theme_option_day:I

    goto :goto_0

    .line 1598
    :cond_2
    sget p1, Lcom/gunes/tv/R$string;->settings_theme_option_system:I

    .line 1603
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->btnThemeSelect:Landroid/widget/Button;

    if-nez v0, :cond_3

    const-string v0, "btnThemeSelect"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_3
    sget v1, Lcom/gunes/tv/R$string;->settings_theme_button_format:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    sget p3, Lcom/gunes/tv/R$layout;->fragment_settings:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroyView()V
    .locals 0

    .line 2180
    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment;->hideBackupProgress()V

    .line 2181
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v2, "view"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    invoke-super/range {p0 .. p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 143
    sget v2, Lcom/gunes/tv/R$id;->vpn_switch:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "findViewById(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 144
    sget v2, Lcom/gunes/tv/R$id;->btn_language_select:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnLanguageSelect:Landroid/widget/Button;

    .line 145
    sget v2, Lcom/gunes/tv/R$id;->btn_theme_select:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnThemeSelect:Landroid/widget/Button;

    .line 146
    sget v2, Lcom/gunes/tv/R$id;->btn_keyboard_select:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnKeyboardSelect:Landroid/widget/Button;

    .line 147
    sget v2, Lcom/gunes/tv/R$id;->btn_advanced_color_customize:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnAdvancedColorCustomize:Landroid/widget/Button;

    .line 148
    sget v2, Lcom/gunes/tv/R$id;->btn_home_sections_config:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnHomeSectionsConfig:Landroid/widget/Button;

    .line 149
    sget v2, Lcom/gunes/tv/R$id;->btn_backup_export:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnBackupExport:Landroid/widget/Button;

    .line 150
    sget v2, Lcom/gunes/tv/R$id;->btn_backup_import:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnBackupImport:Landroid/widget/Button;

    .line 151
    sget v2, Lcom/gunes/tv/R$id;->btn_wifi_transfer:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnWifiTransfer:Landroid/widget/Button;

    if-nez v2, :cond_0

    .line 153
    const-string v2, "btnWifiTransfer"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    new-instance v4, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda56;

    invoke-direct {v4, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda56;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    iget-object v2, v0, Lcom/gunes/tv/SettingsFragment;->btnHomeSectionsConfig:Landroid/widget/Button;

    if-nez v2, :cond_1

    const-string v2, "btnHomeSectionsConfig"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1
    new-instance v4, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda63;

    invoke-direct {v4, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda63;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    sget v2, Lcom/gunes/tv/R$id;->btn_dns_test:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 162
    sget v4, Lcom/gunes/tv/R$id;->btn_speed_test:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 163
    sget v5, Lcom/gunes/tv/R$id;->btn_support:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 164
    sget v6, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    .line 165
    sget v7, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads_yearly:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/Button;

    .line 166
    sget v8, Lcom/gunes/tv/R$id;->btn_early_access:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/Button;

    .line 167
    sget v9, Lcom/gunes/tv/R$id;->btn_send_email_feedback:I

    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Button;

    .line 168
    sget v10, Lcom/gunes/tv/R$id;->btn_usage_guide:I

    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/Button;

    .line 169
    sget v11, Lcom/gunes/tv/R$id;->tv_privacy_policy:I

    invoke-virtual {v1, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 170
    sget v12, Lcom/gunes/tv/R$id;->tv_privacy_options:I

    invoke-virtual {v1, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 171
    sget v13, Lcom/gunes/tv/R$id;->tv_app_version:I

    invoke-virtual {v1, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    .line 172
    sget v14, Lcom/gunes/tv/R$id;->supporter_crown_animation:I

    invoke-virtual {v1, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Lcom/airbnb/lottie/LottieAnimationView;

    .line 173
    sget v15, Lcom/gunes/tv/R$id;->tv_supporter_thanks:I

    invoke-virtual {v1, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    .line 175
    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;->setupLanguageSelection()V

    .line 176
    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;->setupThemeSelection()V

    .line 177
    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;->setupKeyboardSelection()V

    .line 178
    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;->setupAdvancedColorCustomization()V

    .line 179
    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;->setupBackupActions()V

    .line 180
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->setupVpnSwitch$app_release()V

    .line 181
    invoke-direct {v0, v6, v7, v8, v9}, Lcom/gunes/tv/SettingsFragment;->setupSubscriptionButton(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    .line 183
    sget v6, Lcom/gunes/tv/R$string;->settings_app_version_format:I

    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;->getAppVersion()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    sget v6, Lcom/gunes/tv/R$id;->btn_quick_backup:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_2

    new-instance v7, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda64;

    invoke-direct {v7, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda64;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    :cond_2
    sget v6, Lcom/gunes/tv/R$id;->settings_scroll_view:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ScrollView;

    .line 192
    sget v7, Lcom/gunes/tv/R$id;->header_cat_appearance:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 193
    sget v8, Lcom/gunes/tv/R$id;->header_cat_security:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 194
    sget v13, Lcom/gunes/tv/R$id;->header_cat_input:I

    invoke-virtual {v1, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    .line 195
    sget v3, Lcom/gunes/tv/R$id;->header_cat_backup:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v16, v15

    .line 196
    sget v15, Lcom/gunes/tv/R$id;->header_cat_about:I

    invoke-virtual {v1, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    move-object/from16 v17, v14

    .line 198
    sget v14, Lcom/gunes/tv/R$id;->chip_cat_appearance:I

    invoke-virtual {v1, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object/from16 v18, v12

    if-eqz v14, :cond_3

    new-instance v12, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda66;

    invoke-direct {v12, v7, v6}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda66;-><init>(Landroid/view/View;Landroid/widget/ScrollView;)V

    invoke-virtual {v14, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    :cond_3
    sget v7, Lcom/gunes/tv/R$id;->chip_cat_security:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_4

    new-instance v12, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda67;

    invoke-direct {v12, v8, v6}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda67;-><init>(Landroid/view/View;Landroid/widget/ScrollView;)V

    invoke-virtual {v7, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    :cond_4
    sget v7, Lcom/gunes/tv/R$id;->chip_cat_input:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_5

    new-instance v8, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda68;

    invoke-direct {v8, v13, v6}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda68;-><init>(Landroid/view/View;Landroid/widget/ScrollView;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    :cond_5
    sget v7, Lcom/gunes/tv/R$id;->chip_cat_backup:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_6

    new-instance v8, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda69;

    invoke-direct {v8, v3, v6}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda69;-><init>(Landroid/view/View;Landroid/widget/ScrollView;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    :cond_6
    sget v3, Lcom/gunes/tv/R$id;->chip_cat_about:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_7

    new-instance v7, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda70;

    invoke-direct {v7, v15, v6}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda70;-><init>(Landroid/view/View;Landroid/widget/ScrollView;)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    :cond_7
    new-instance v3, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda71;

    invoke-direct {v3, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda71;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda72;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda72;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda57;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda57;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v5, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda58;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda58;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v9, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda59;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda59;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v10, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda60;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda60;-><init>(Lcom/gunes/tv/SettingsFragment;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    instance-of v3, v2, Lcom/gunes/tv/MainActivity;

    if-eqz v3, :cond_8

    check-cast v2, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_8
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_9

    .line 232
    invoke-static {v2}, Lcom/gunes/tv/MainActivityAdsKt;->loadRewardedAdForSupport(Lcom/gunes/tv/MainActivity;)V

    :cond_9
    const/4 v3, 0x0

    if-eqz v2, :cond_a

    .line 233
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    const-string/jumbo v5, "requireContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/gunes/tv/ConsentHelperKt;->isPrivacyOptionsRequired(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_a

    move-object/from16 v12, v18

    .line 234
    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    new-instance v4, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda61;

    invoke-direct {v4, v2}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda61;-><init>(Lcom/gunes/tv/MainActivity;)V

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    :cond_a
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-string v4, "AdPrefs"

    invoke-virtual {v2, v4, v3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 241
    const-string v4, "hasSupporterBadge"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_c

    if-eqz v17, :cond_b

    move-object/from16 v14, v17

    .line 243
    invoke-virtual {v14, v3}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    :cond_b
    if-eqz v16, :cond_e

    move-object/from16 v15, v16

    .line 244
    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_c
    move-object/from16 v15, v16

    move-object/from16 v14, v17

    const/16 v2, 0x8

    if-eqz v14, :cond_d

    .line 246
    invoke-virtual {v14, v2}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    :cond_d
    if-eqz v15, :cond_e

    .line 247
    invoke-virtual {v15, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 250
    :cond_e
    :goto_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    const-string v4, "arg_restore_backup_uri"

    if-lt v2, v3, :cond_f

    .line 251
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_10

    const-class v3, Landroid/net/Uri;

    invoke-static {v2, v4, v3}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/net/Uri;

    goto :goto_2

    .line 254
    :cond_f
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_10

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/net/Uri;

    goto :goto_2

    :cond_10
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_12

    .line 257
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 258
    :cond_11
    new-instance v2, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda62;

    invoke-direct {v2, v0, v3}, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda62;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_12
    return-void
.end method

.method public final setupVpnSwitch$app_release()V
    .locals 8

    .line 1668
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-nez v0, :cond_0

    return-void

    .line 1670
    :cond_0
    const-string/jumbo v1, "vpnSwitch"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    invoke-virtual {v0, v2}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1671
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v3, "requireContext(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1672
    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isVpnActivatedInPrefs(Landroid/content/Context;)Z

    move-result v3

    .line 1673
    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->getVpnControlAvailability(Landroid/content/Context;)Lcom/gunes/tv/VpnControlAvailability;

    move-result-object v4

    sget-object v5, Lcom/gunes/tv/VpnControlAvailability;->READY:Lcom/gunes/tv/VpnControlAvailability;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v4, v5, :cond_2

    move v4, v6

    goto :goto_0

    :cond_2
    move v4, v7

    :goto_0
    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v6, v7

    :goto_1
    if-eq v3, v6, :cond_4

    .line 1676
    invoke-static {v0, v6}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1678
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-nez v0, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_5
    invoke-virtual {v0, v6}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 1679
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-nez v0, :cond_6

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    move-object v2, v0

    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitchListener:Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;

    check-cast v0, Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v2, v0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public final startImportFromUri(Landroid/net/Uri;)V
    .locals 1

    const-string/jumbo v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 776
    invoke-direct {p0, p1}, Lcom/gunes/tv/SettingsFragment;->prepareBackupImport(Landroid/net/Uri;)V

    return-void
.end method

.method public final updateVpnSwitchState$app_release(Z)V
    .locals 4

    .line 1610
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-nez v0, :cond_0

    return-void

    .line 1611
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->TAG_VPN:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Broadcast al\u0131nd\u0131, Switch g\u00fcncelleniyor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1613
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    const-string/jumbo v1, "vpnSwitch"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    invoke-virtual {v0, v2}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1614
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-nez v0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    invoke-virtual {v0, p1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 1615
    invoke-virtual {p0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v3, "requireContext(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1616
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-nez p1, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, p1

    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment;->vpnSwitchListener:Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;

    check-cast p1, Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v2, p1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method
