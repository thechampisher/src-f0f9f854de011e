package com.gunes.tv;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import androidx.media3.common.MimeTypes;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.actions.SearchIntents;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.Constants;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: LauncherArtworkProvider.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0084\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\b\u0007\u0018\u0000 @2\u00020\u0001:\u0001@B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0016JO\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\b\u001a\u00020\t2\u0010\u0010\f\u001a\f\u0012\u0006\b\u0001\u0012\u00020\u0007\u0018\u00010\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u00072\u0010\u0010\u000f\u001a\f\u0012\u0006\b\u0001\u0012\u00020\u0007\u0018\u00010\r2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0007H\u0016¢\u0006\u0002\u0010\u0011J\u001c\u0010\u0012\u001a\u0004\u0018\u00010\t2\u0006\u0010\b\u001a\u00020\t2\b\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0016J1\u0010\u0015\u001a\u00020\u00162\u0006\u0010\b\u001a\u00020\t2\b\u0010\u000e\u001a\u0004\u0018\u00010\u00072\u0010\u0010\u000f\u001a\f\u0012\u0006\b\u0001\u0012\u00020\u0007\u0018\u00010\rH\u0016¢\u0006\u0002\u0010\u0017J;\u0010\u0018\u001a\u00020\u00162\u0006\u0010\b\u001a\u00020\t2\b\u0010\u0013\u001a\u0004\u0018\u00010\u00142\b\u0010\u000e\u001a\u0004\u0018\u00010\u00072\u0010\u0010\u000f\u001a\f\u0012\u0006\b\u0001\u0012\u00020\u0007\u0018\u00010\rH\u0016¢\u0006\u0002\u0010\u0019J\u0018\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u001c\u001a\u00020\u0007H\u0016J\u0018\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u001c\u001a\u00020\u0007H\u0016J\"\u0010\u001f\u001a\u00020\u001e2\u0006\u0010\b\u001a\u00020\t2\u0006\u0010 \u001a\u00020\u00072\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\"\u0010#\u001a\u0004\u0018\u00010$2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u00162\u0006\u0010(\u001a\u00020\u0016H\u0002J \u0010)\u001a\u00020\u00162\u0006\u0010*\u001a\u00020+2\u0006\u0010'\u001a\u00020\u00162\u0006\u0010(\u001a\u00020\u0016H\u0002J.\u0010,\u001a\u0004\u0018\u00010$2\u0006\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020\u00072\b\b\u0002\u0010'\u001a\u00020\u00162\b\b\u0002\u0010(\u001a\u00020\u0016H\u0002J0\u00100\u001a\u00020$2\u0006\u0010/\u001a\u00020$2\u0006\u00101\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u00162\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u00020\u0016H\u0002J(\u00106\u001a\u0002072\u0006\u00108\u001a\u0002092\u0006\u00101\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u00162\u0006\u00105\u001a\u00020\u0016H\u0002J \u0010:\u001a\u00020$2\u0006\u00101\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u00162\u0006\u0010;\u001a\u00020\u0007H\u0002J\u0010\u0010<\u001a\u00020\u00072\u0006\u0010/\u001a\u00020\u0007H\u0002J\u0010\u0010=\u001a\u00020\u00072\u0006\u0010;\u001a\u00020\u0007H\u0002J\u0010\u0010>\u001a\u00020\u00072\u0006\u0010?\u001a\u00020\u0007H\u0002¨\u0006A"}, d2 = {"Lcom/gunes/tv/LauncherArtworkProvider;", "Landroid/content/ContentProvider;", "<init>", "()V", "onCreate", "", "getType", "", "uri", "Landroid/net/Uri;", SearchIntents.EXTRA_QUERY, "Landroid/database/Cursor;", "projection", "", "selection", "selectionArgs", "sortOrder", "(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;", "insert", "values", "Landroid/content/ContentValues;", TranslationsController.RuntimeTranslation.DELETE, "", "(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I", "update", "(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I", "openFile", "Landroid/os/ParcelFileDescriptor;", "mode", "openAssetFile", "Landroid/content/res/AssetFileDescriptor;", "openTypedAssetFile", "mimeTypeFilter", "opts", "Landroid/os/Bundle;", "decodeSampledBitmap", "Landroid/graphics/Bitmap;", "bytes", "", "reqWidth", "reqHeight", "calculateInSampleSize", "options", "Landroid/graphics/BitmapFactory$Options;", "loadBitmap", "context", "Landroid/content/Context;", "source", "renderBitmap", "width", "height", LauncherArtworkProvider.PARAM_SCALE, "", "progressPercent", "drawProgressBar", "", "canvas", "Landroid/graphics/Canvas;", "createPlaceholderBitmap", Constants.ScionAnalytics.PARAM_LABEL, "extractPlaceholderLabel", "extractInitials", "sha1", "value", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class LauncherArtworkProvider extends ContentProvider {
    private static final int CACHE_SCHEMA_VERSION = 6;
    private static final int DEFAULT_HEIGHT = 900;
    private static final float DEFAULT_SCALE = 1.0f;
    private static final int DEFAULT_WIDTH = 1600;
    private static final String PARAM_HEIGHT = "h";
    private static final String PARAM_PROGRESS = "progress";
    private static final String PARAM_SCALE = "scale";
    private static final String PARAM_SOURCE = "src";
    private static final String PARAM_WIDTH = "w";
    private static final String PATH_IMAGE = "image";
    private static final String PLACEHOLDER_PREFIX = "placeholder:";

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues values) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return 0;
    }

    /* JADX INFO: compiled from: LauncherArtworkProvider.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J8\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\u00102\b\b\u0002\u0010\u001a\u001a\u00020\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/LauncherArtworkProvider$Companion;", "", "<init>", "()V", "PATH_IMAGE", "", "PARAM_SOURCE", "PARAM_WIDTH", "PARAM_HEIGHT", "PARAM_SCALE", "PARAM_PROGRESS", "PLACEHOLDER_PREFIX", "DEFAULT_WIDTH", "", "DEFAULT_HEIGHT", "DEFAULT_SCALE", "", "CACHE_SCHEMA_VERSION", "buildUri", "Landroid/net/Uri;", "context", "Landroid/content/Context;", "sourceUrl", "width", "height", LauncherArtworkProvider.PARAM_SCALE, "progressPercent", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ Uri buildUri$default(Companion companion, Context context, String str, int i, int i2, float f, int i3, int i4, Object obj) {
            if ((i4 & 32) != 0) {
                i3 = 0;
            }
            return companion.buildUri(context, str, i, i2, f, i3);
        }

        public final Uri buildUri(Context context, String sourceUrl, int width, int height, float scale, int progressPercent) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(sourceUrl, "sourceUrl");
            Uri uriBuild = new Uri.Builder().scheme(FirebaseAnalytics.Param.CONTENT).authority(context.getPackageName() + ".launcherart").appendPath("image").appendQueryParameter(LauncherArtworkProvider.PARAM_SOURCE, sourceUrl).appendQueryParameter(LauncherArtworkProvider.PARAM_WIDTH, String.valueOf(width)).appendQueryParameter("h", String.valueOf(height)).appendQueryParameter(LauncherArtworkProvider.PARAM_SCALE, String.valueOf(scale)).appendQueryParameter("progress", String.valueOf(RangesKt.coerceIn(progressPercent, 0, 100))).build();
            Intrinsics.checkNotNullExpressionValue(uriBuild, "build(...)");
            return uriBuild;
        }
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return MimeTypes.IMAGE_PNG;
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws Throwable {
        Throwable th;
        Object objM11376constructorimpl;
        Bitmap bitmapCreatePlaceholderBitmap;
        FileOutputStream fileOutputStream;
        Integer intOrNull;
        Float floatOrNull;
        Integer intOrNull2;
        Integer intOrNull3;
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Context context = getContext();
        if (context == null) {
            throw new FileNotFoundException("Provider context missing");
        }
        int iCoerceIn = 0;
        if (!StringsKt.contains$default((CharSequence) mode, (CharSequence) "r", false, 2, (Object) null)) {
            throw new FileNotFoundException("Read-only provider");
        }
        List<String> pathSegments = uri.getPathSegments();
        Intrinsics.checkNotNullExpressionValue(pathSegments, "getPathSegments(...)");
        if (!Intrinsics.areEqual(CollectionsKt.firstOrNull((List) pathSegments), "image")) {
            throw new FileNotFoundException("Unsupported uri path: " + uri);
        }
        String queryParameter = uri.getQueryParameter(PARAM_SOURCE);
        if (queryParameter != null) {
            if (StringsKt.isBlank(queryParameter)) {
                queryParameter = null;
            }
            if (queryParameter != null) {
                String queryParameter2 = uri.getQueryParameter(PARAM_WIDTH);
                int iCoerceIn2 = (queryParameter2 == null || (intOrNull3 = StringsKt.toIntOrNull(queryParameter2)) == null) ? 1600 : RangesKt.coerceIn(intOrNull3.intValue(), 256, 4096);
                String queryParameter3 = uri.getQueryParameter("h");
                int iCoerceIn3 = (queryParameter3 == null || (intOrNull2 = StringsKt.toIntOrNull(queryParameter3)) == null) ? 900 : RangesKt.coerceIn(intOrNull2.intValue(), 256, 4096);
                String queryParameter4 = uri.getQueryParameter(PARAM_SCALE);
                float fCoerceIn = (queryParameter4 == null || (floatOrNull = StringsKt.toFloatOrNull(queryParameter4)) == null) ? 1.0f : RangesKt.coerceIn(floatOrNull.floatValue(), 0.1f, 2.0f);
                String queryParameter5 = uri.getQueryParameter("progress");
                if (queryParameter5 != null && (intOrNull = StringsKt.toIntOrNull(queryParameter5)) != null) {
                    iCoerceIn = RangesKt.coerceIn(intOrNull.intValue(), 0, 100);
                }
                int i = iCoerceIn;
                File file = new File(context.getCacheDir(), "launcher_art_cache");
                file.mkdirs();
                String strSha1 = sha1("6|" + queryParameter + "|" + iCoerceIn2 + "|" + iCoerceIn3 + "|" + fCoerceIn + "|" + i);
                StringBuilder sb = new StringBuilder();
                sb.append(strSha1);
                sb.append(".png");
                File file2 = new File(file, sb.toString());
                synchronized (this) {
                    try {
                        if (!file2.exists()) {
                            try {
                                try {
                                    try {
                                        if (StringsKt.startsWith(queryParameter, PLACEHOLDER_PREFIX, true)) {
                                            bitmapCreatePlaceholderBitmap = createPlaceholderBitmap(iCoerceIn2, iCoerceIn3, extractPlaceholderLabel(queryParameter));
                                        } else {
                                            try {
                                                Result.Companion companion = Result.INSTANCE;
                                                LauncherArtworkProvider launcherArtworkProvider = this;
                                                objM11376constructorimpl = Result.m11376constructorimpl(loadBitmap(context, queryParameter, iCoerceIn2, iCoerceIn3));
                                            } catch (Throwable th2) {
                                                Result.Companion companion2 = Result.INSTANCE;
                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                            }
                                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                objM11376constructorimpl = null;
                                            }
                                            bitmapCreatePlaceholderBitmap = (Bitmap) objM11376constructorimpl;
                                            if (bitmapCreatePlaceholderBitmap == null) {
                                                bitmapCreatePlaceholderBitmap = createPlaceholderBitmap(iCoerceIn2, iCoerceIn3, extractPlaceholderLabel(queryParameter));
                                            }
                                            Bitmap bitmap = bitmapCreatePlaceholderBitmap;
                                            Bitmap bitmapRenderBitmap = renderBitmap(bitmap, iCoerceIn2, iCoerceIn3, fCoerceIn, i);
                                            fileOutputStream = new FileOutputStream(file2);
                                            bitmapRenderBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                                            CloseableKt.closeFinally(fileOutputStream, null);
                                            bitmapRenderBitmap.recycle();
                                            bitmap.recycle();
                                        }
                                        bitmapRenderBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                                        CloseableKt.closeFinally(fileOutputStream, null);
                                        bitmapRenderBitmap.recycle();
                                        bitmap.recycle();
                                    } catch (Throwable th3) {
                                        try {
                                            throw th3;
                                        } catch (Throwable th4) {
                                            CloseableKt.closeFinally(fileOutputStream, th3);
                                            throw th4;
                                        }
                                    }
                                    Bitmap bitmapRenderBitmap2 = renderBitmap(bitmap, iCoerceIn2, iCoerceIn3, fCoerceIn, i);
                                    fileOutputStream = new FileOutputStream(file2);
                                } catch (Throwable th5) {
                                    th = th5;
                                    th = th;
                                    throw th;
                                }
                                Bitmap bitmap2 = bitmapCreatePlaceholderBitmap;
                            } catch (Throwable th6) {
                                th = th6;
                                throw th;
                            }
                        }
                        Unit unit = Unit.INSTANCE;
                        ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(file2, 268435456);
                        Intrinsics.checkNotNullExpressionValue(parcelFileDescriptorOpen, "open(...)");
                        return parcelFileDescriptorOpen;
                    } catch (Throwable th7) {
                        th = th7;
                    }
                }
            }
        }
        throw new FileNotFoundException("Missing source parameter");
    }

    @Override // android.content.ContentProvider
    public AssetFileDescriptor openAssetFile(Uri uri, String mode) throws FileNotFoundException {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(mode, "mode");
        return new AssetFileDescriptor(openFile(uri, mode), 0L, -1L);
    }

    @Override // android.content.ContentProvider
    public AssetFileDescriptor openTypedAssetFile(Uri uri, String mimeTypeFilter, Bundle opts) throws FileNotFoundException {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(mimeTypeFilter, "mimeTypeFilter");
        if (!Intrinsics.areEqual(mimeTypeFilter, "*/*") && !StringsKt.startsWith$default(mimeTypeFilter, "image/", false, 2, (Object) null)) {
            throw new FileNotFoundException("Unsupported MIME type: " + mimeTypeFilter);
        }
        return openAssetFile(uri, "r");
    }

    private final Bitmap decodeSampledBitmap(byte[] bytes, int reqWidth, int reqHeight) {
        if (bytes.length == 0) {
            return null;
        }
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
            options.inSampleSize = calculateInSampleSize(options, reqWidth, reqHeight);
            options.inJustDecodeBounds = false;
            return BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
        } catch (Throwable unused) {
            return null;
        }
    }

    private final int calculateInSampleSize(BitmapFactory.Options options, int reqWidth, int reqHeight) {
        int i = options.outHeight;
        int i2 = options.outWidth;
        int i3 = 1;
        if (i <= reqHeight && i2 <= reqWidth) {
            return 1;
        }
        int i4 = i / 2;
        int i5 = i2 / 2;
        while (i4 / i3 >= reqHeight && i5 / i3 >= reqWidth) {
            i3 *= 2;
        }
        return i3;
    }

    static /* synthetic */ Bitmap loadBitmap$default(LauncherArtworkProvider launcherArtworkProvider, Context context, String str, int i, int i2, int i3, Object obj) {
        if ((i3 & 4) != 0) {
            i = 1600;
        }
        if ((i3 & 8) != 0) {
            i2 = 900;
        }
        return launcherArtworkProvider.loadBitmap(context, str, i, i2);
    }

    private final Bitmap loadBitmap(Context context, String source, int reqWidth, int reqHeight) {
        Object objM11376constructorimpl;
        String lowerCase;
        Bitmap bitmapDecodeSampledBitmap;
        Uri uri = Uri.parse(source);
        if (StringsKt.equals(uri.getScheme(), FirebaseAnalytics.Param.CONTENT, true)) {
            if (Intrinsics.areEqual(uri.getAuthority(), context.getPackageName() + ".launcherart")) {
                return null;
            }
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            LauncherArtworkProvider launcherArtworkProvider = this;
            String scheme = uri.getScheme();
            if (scheme != null) {
                lowerCase = scheme.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTP) || Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTPS)) {
                URLConnection uRLConnectionOpenConnection = new URL(source).openConnection();
                Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(10000);
                httpURLConnection.setInstanceFollowRedirects(true);
                httpURLConnection.setRequestProperty("User-Agent", "GunesTV-LauncherArt/1.0");
                try {
                    InputStream inputStream = httpURLConnection.getInputStream();
                    try {
                        InputStream inputStream2 = inputStream;
                        Intrinsics.checkNotNull(inputStream2);
                        byte[] bytes = ByteStreamsKt.readBytes(inputStream2);
                        CloseableKt.closeFinally(inputStream, null);
                        bitmapDecodeSampledBitmap = decodeSampledBitmap(bytes, reqWidth, reqHeight);
                        httpURLConnection.disconnect();
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(inputStream, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    httpURLConnection.disconnect();
                    throw th3;
                }
            } else {
                InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
                if (inputStreamOpenInputStream != null) {
                    InputStream inputStream3 = inputStreamOpenInputStream;
                    try {
                        bitmapDecodeSampledBitmap = decodeSampledBitmap(ByteStreamsKt.readBytes(inputStream3), reqWidth, reqHeight);
                        CloseableKt.closeFinally(inputStream3, null);
                    } catch (Throwable th4) {
                        try {
                            throw th4;
                        } catch (Throwable th5) {
                            CloseableKt.closeFinally(inputStream3, th4);
                            throw th5;
                        }
                    }
                } else {
                    bitmapDecodeSampledBitmap = null;
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(bitmapDecodeSampledBitmap);
        } catch (Throwable th6) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th6));
        }
        return (Bitmap) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final Bitmap renderBitmap(Bitmap source, int width, int height, float scale, int progressPercent) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.drawColor(Color.parseColor("#111827"));
        float f = width;
        float f2 = height;
        float fMin = Math.min((f * scale) / source.getWidth(), (scale * f2) / source.getHeight());
        float width2 = source.getWidth() * fMin;
        float height2 = source.getHeight() * fMin;
        float f3 = (f - width2) / 2.0f;
        float f4 = (f2 - height2) / 2.0f;
        canvas.drawBitmap(source, (Rect) null, new RectF(f3, f4, width2 + f3, height2 + f4), new Paint(3));
        drawProgressBar(canvas, width, height, progressPercent);
        return bitmapCreateBitmap;
    }

    private final void drawProgressBar(Canvas canvas, int width, int height, int progressPercent) {
        if (1 > progressPercent || progressPercent >= 100) {
            return;
        }
        float f = height;
        float fMax = Math.max(10.0f, 0.026f * f);
        float f2 = width;
        float f3 = 0.08f * f2;
        float f4 = (f - (0.055f * f)) - fMax;
        float f5 = f4 + fMax;
        float f6 = fMax / 2.0f;
        RectF rectF = new RectF(f3, f4, f2 - f3, f5);
        RectF rectF2 = new RectF(rectF.left, rectF.top, rectF.left + (rectF.width() * (progressPercent / 100.0f)), rectF.bottom);
        Paint paint = new Paint(1);
        paint.setColor(Color.argb(150, 255, 255, 255));
        Paint paint2 = new Paint(1);
        paint2.setColor(Color.parseColor("#E53935"));
        canvas.drawRoundRect(rectF, f6, f6, paint);
        canvas.drawRoundRect(rectF2, f6, f6, paint2);
    }

    private final Bitmap createPlaceholderBitmap(int width, int height, String label) {
        int iMax = Math.max(width, 256);
        int iMax2 = Math.max(height, 256);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iMax, iMax2, Bitmap.Config.ARGB_8888);
        Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint(1);
        paint.setColor(Color.parseColor("#1F2937"));
        float fMin = Math.min(iMax, iMax2) * 0.08f;
        float f = iMax;
        float f2 = iMax2;
        canvas.drawRoundRect(new RectF(0.0f, 0.0f, f, f2), fMin, fMin, paint);
        String strExtractInitials = extractInitials(label);
        Paint paint2 = new Paint(1);
        paint2.setColor(-1);
        paint2.setTextAlign(Paint.Align.CENTER);
        paint2.setTypeface(Typeface.create(Typeface.DEFAULT_BOLD, 1));
        paint2.setTextSize(Math.min(iMax, iMax2) * 0.38f);
        canvas.drawText(strExtractInitials, f / 2.0f, (f2 / 2.0f) - ((paint2.descent() + paint2.ascent()) / 2.0f), paint2);
        return bitmapCreateBitmap;
    }

    private final String extractPlaceholderLabel(String source) {
        if (!StringsKt.startsWith(source, PLACEHOLDER_PREFIX, true)) {
            return "TV";
        }
        String string = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(source, PLACEHOLDER_PREFIX, (String) null, 2, (Object) null)).toString();
        return string.length() != 0 ? string : "TV";
    }

    private final String extractInitials(String label) {
        String string = StringsKt.trim((CharSequence) new Regex("[^\\p{L}\\p{N}\\s]").replace(label, " ")).toString();
        if (string.length() == 0) {
            return "TV";
        }
        List<String> listSplit = new Regex("\\s+").split(string, 0);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit) {
            if (!StringsKt.isBlank((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            return "TV";
        }
        if (arrayList2.size() == 1) {
            String upperCase = StringsKt.take((String) CollectionsKt.first((List) arrayList2), 2).toUpperCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            return upperCase;
        }
        String upperCase2 = (StringsKt.take((String) CollectionsKt.first((List) arrayList2), 1) + StringsKt.take((String) arrayList2.get(1), 1)).toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
        return upperCase2;
    }

    private final String sha1(String value) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-1");
        byte[] bytes = value.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        byte[] bArrDigest = messageDigest.digest(bytes);
        StringBuilder sb = new StringBuilder(bArrDigest.length * 2);
        Intrinsics.checkNotNull(bArrDigest);
        for (byte b : bArrDigest) {
            String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            sb.append(str);
        }
        return sb.toString();
    }
}
