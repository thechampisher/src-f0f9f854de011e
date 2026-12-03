package com.gunes.tv;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.Arrays;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.vosk.Model;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lorg/vosk/Model;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VoskModelManager$getOrDownloadModel$2$1", f = "AiSubtitleProviderClients.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VoskModelManager$getOrDownloadModel$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Model>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ Function1<String, Unit> $onProgress;
    final /* synthetic */ String $resolved;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    VoskModelManager$getOrDownloadModel$2$1(Context context, String str, Function1<? super String, Unit> function1, Continuation<? super VoskModelManager$getOrDownloadModel$2$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$resolved = str;
        this.$onProgress = function1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        VoskModelManager$getOrDownloadModel$2$1 voskModelManager$getOrDownloadModel$2$1 = new VoskModelManager$getOrDownloadModel$2$1(this.$context, this.$resolved, this.$onProgress, continuation);
        voskModelManager$getOrDownloadModel$2$1.L$0 = obj;
        return voskModelManager$getOrDownloadModel$2$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Model> continuation) {
        return ((VoskModelManager$getOrDownloadModel$2$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        VoskModelManager$getOrDownloadModel$2$1 voskModelManager$getOrDownloadModel$2$1;
        Unit unit;
        Unit unit2;
        Throwable th;
        Throwable th2;
        Throwable th3;
        FileOutputStream fileOutputStream;
        byte[] bArr;
        this = this;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        File file = new File(this.$context.getApplicationContext().getFilesDir(), "ai_vosk_models");
        File file2 = new File(file, this.$resolved);
        File fileFindValidExtractedModelRoot = VoskModelManager.INSTANCE.findValidExtractedModelRoot(file2);
        if (fileFindValidExtractedModelRoot == null) {
            String str = (String) VoskModelManager.MODEL_URLS.get(this.$resolved);
            if (str == null) {
                str = (String) MapsKt.getValue(VoskModelManager.MODEL_URLS, "en");
            }
            String nativeName = AiSubtitleSettingsManager.INSTANCE.findSourceLanguageOption(this.$resolved).getNativeName();
            Function1<String, Unit> function1 = this.$onProgress;
            if (function1 != null) {
                function1.invoke("📥 Ücretsiz AI ses paketi indiriliyor (" + nativeName + "): %0...");
            }
            FilesKt.deleteRecursively(file2);
            file2.mkdirs();
            File file3 = new File(file, "temp_" + this.$resolved + ".zip");
            try {
                try {
                    Response responseExecute = AiSubtitleHttpClient.INSTANCE.getClient().newCall(new Request.Builder().url(str).get().build()).execute();
                    Function1<String, Unit> function2 = this.$onProgress;
                    try {
                        Response response = responseExecute;
                        try {
                            if (!response.getIsSuccessful()) {
                                throw new IllegalStateException("Ses modeli indirilemedi (HTTP " + response.code() + ")");
                            }
                            ResponseBody responseBodyBody = response.body();
                            if (responseBodyBody == null) {
                                throw new IllegalStateException("Boş ses modeli yanıtı");
                            }
                            long contentLength = responseBodyBody.getContentLength();
                            InputStream inputStreamByteStream = responseBodyBody.byteStream();
                            try {
                                InputStream inputStream = inputStreamByteStream;
                                FileOutputStream fileOutputStream2 = new FileOutputStream(file3);
                                try {
                                    FileOutputStream fileOutputStream3 = fileOutputStream2;
                                    byte[] bArr2 = new byte[32768];
                                    int i = -1;
                                    long j = 0;
                                    while (true) {
                                        int i2 = inputStream.read(bArr2);
                                        if (i2 <= 0) {
                                            break;
                                        }
                                        inputStream = inputStream;
                                        try {
                                            fileOutputStream3.write(bArr2, 0, i2);
                                            long j2 = ((long) i2) + j;
                                            if (contentLength > 0) {
                                                fileOutputStream = fileOutputStream3;
                                                bArr = bArr2;
                                                int iCoerceIn = RangesKt.coerceIn((int) ((100 * j2) / contentLength), 0, 100);
                                                if (iCoerceIn != i && iCoerceIn % 4 == 0) {
                                                    double d = j2 / 1048576.0d;
                                                    double d2 = contentLength / 1048576.0d;
                                                    if (function2 != null) {
                                                        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                                        String str2 = String.format(Locale.US, "📥 AI ses paketi (%s): %%%d (%.1f / %.1f MB)", Arrays.copyOf(new Object[]{nativeName, Boxing.boxInt(iCoerceIn), Boxing.boxDouble(d), Boxing.boxDouble(d2)}, 4));
                                                        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                                                        function2.invoke(str2);
                                                    }
                                                    i = iCoerceIn;
                                                    bArr2 = bArr;
                                                    j = j2;
                                                    fileOutputStream3 = fileOutputStream;
                                                }
                                            } else {
                                                fileOutputStream = fileOutputStream3;
                                                bArr = bArr2;
                                            }
                                            fileOutputStream3 = fileOutputStream;
                                            bArr2 = bArr;
                                            j = j2;
                                        } catch (Throwable th4) {
                                            th = th4;
                                        }
                                        th = th4;
                                        Throwable th5 = th;
                                        try {
                                            throw th5;
                                        } catch (Throwable th6) {
                                            try {
                                                CloseableKt.closeFinally(fileOutputStream2, th5);
                                                throw th6;
                                            } catch (Throwable th7) {
                                                th = th7;
                                                th3 = th;
                                                try {
                                                    throw th3;
                                                } catch (Throwable th8) {
                                                    CloseableKt.closeFinally(inputStreamByteStream, th3);
                                                    throw th8;
                                                }
                                            }
                                        }
                                    }
                                    Unit unit3 = Unit.INSTANCE;
                                    unit = null;
                                    try {
                                        CloseableKt.closeFinally(fileOutputStream2, null);
                                        Unit unit4 = Unit.INSTANCE;
                                        try {
                                            CloseableKt.closeFinally(inputStreamByteStream, null);
                                            Unit unit5 = Unit.INSTANCE;
                                            try {
                                                CloseableKt.closeFinally(responseExecute, null);
                                                voskModelManager$getOrDownloadModel$2$1 = this;
                                                Function1<String, Unit> function3 = voskModelManager$getOrDownloadModel$2$1.$onProgress;
                                                if (function3 != null) {
                                                    function3.invoke("📦 AI ses modeli hazırlanıyor (" + nativeName + ")...");
                                                }
                                                VoskModelManager.INSTANCE.unzipSafely(file3, file2);
                                                try {
                                                    Result.Companion companion = Result.INSTANCE;
                                                    Result.m11376constructorimpl(Boxing.boxBoolean(file3.delete()));
                                                } catch (Throwable th9) {
                                                    Result.Companion companion2 = Result.INSTANCE;
                                                    Result.m11376constructorimpl(ResultKt.createFailure(th9));
                                                }
                                                fileFindValidExtractedModelRoot = VoskModelManager.INSTANCE.findValidExtractedModelRoot(file2);
                                                if (fileFindValidExtractedModelRoot == null) {
                                                    throw new IllegalStateException("İndirilen ses modeli klasörü doğrulanamadı.");
                                                }
                                            } catch (Throwable th10) {
                                                th = th10;
                                                th = th;
                                                try {
                                                    Result.Companion companion3 = Result.INSTANCE;
                                                    Result.m11376constructorimpl(Boxing.boxBoolean(file3.delete()));
                                                    throw th;
                                                } catch (Throwable th11) {
                                                    Result.Companion companion4 = Result.INSTANCE;
                                                    Result.m11376constructorimpl(ResultKt.createFailure(th11));
                                                    throw th;
                                                }
                                            }
                                        } catch (Throwable th12) {
                                            th = th12;
                                            th2 = th;
                                            try {
                                                throw th2;
                                            } catch (Throwable th13) {
                                                CloseableKt.closeFinally(responseExecute, th2);
                                                throw th13;
                                            }
                                        }
                                    } catch (Throwable th14) {
                                        th = th14;
                                        th3 = th;
                                        throw th3;
                                    }
                                } catch (Throwable th15) {
                                    th = th15;
                                }
                            } catch (Throwable th16) {
                                th = th16;
                            }
                        } catch (Throwable th17) {
                            th = th17;
                            th2 = th;
                            throw th2;
                        }
                    } catch (Throwable th18) {
                        th = th18;
                    }
                } catch (Throwable th19) {
                    th = th19;
                    th = th;
                    Result.Companion companion5 = Result.INSTANCE;
                    Result.m11376constructorimpl(Boxing.boxBoolean(file3.delete()));
                    throw th;
                }
            } catch (Throwable th20) {
                th = th20;
            }
        } else {
            voskModelManager$getOrDownloadModel$2$1 = this;
            unit = null;
        }
        try {
            Result.Companion companion6 = Result.INSTANCE;
            Model model = VoskModelManager.loadedModel;
            if (model != null) {
                model.close();
                unit2 = Unit.INSTANCE;
            } else {
                unit2 = unit;
            }
            Result.m11376constructorimpl(unit2);
        } catch (Throwable th21) {
            Result.Companion companion7 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th21));
        }
        Model model2 = new Model(fileFindValidExtractedModelRoot.getAbsolutePath());
        VoskModelManager voskModelManager = VoskModelManager.INSTANCE;
        VoskModelManager.loadedLangCode = voskModelManager$getOrDownloadModel$2$1.$resolved;
        VoskModelManager voskModelManager2 = VoskModelManager.INSTANCE;
        VoskModelManager.loadedModel = model2;
        return model2;
    }
}
