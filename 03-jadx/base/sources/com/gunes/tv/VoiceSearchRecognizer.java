package com.gunes.tv;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.speech.RecognitionListener;
import android.speech.SpeechRecognizer;
import android.util.Log;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: VoiceSearchRecognizer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006*\u0001!\b\u0007\u0018\u0000 *2\u00020\u0001:\u0001*B\u0088\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00126\u0010\u0007\u001a2\u0012\u0013\u0012\u00110\u0005¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u00110\f¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\b\u0012\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0010\u0012!\u0010\u0011\u001a\u001d\u0012\u0013\u0012\u00110\f¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u0013\u0012\u0004\u0012\u00020\u000e0\u0012¢\u0006\u0004\b\u0014\u0010\u0015J\u0006\u0010\u001e\u001a\u00020\u000eJ\u0006\u0010\u001f\u001a\u00020\u000eJ\u0012\u0010#\u001a\u00020\u00052\b\u0010$\u001a\u0004\u0018\u00010%H\u0002J\b\u0010&\u001a\u00020\u000eH\u0002J\b\u0010'\u001a\u00020\u000eH\u0002J\u0010\u0010(\u001a\u00020\u000e2\u0006\u0010)\u001a\u00020\fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R>\u0010\u0007\u001a2\u0012\u0013\u0012\u00110\u0005¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u00110\f¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R)\u0010\u0011\u001a\u001d\u0012\u0013\u0012\u00110\f¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u0013\u0012\u0004\u0012\u00020\u000e0\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u00020!X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\"¨\u0006+"}, d2 = {"Lcom/gunes/tv/VoiceSearchRecognizer;", "", "context", "Landroid/content/Context;", "prompt", "", "tag", "onQuery", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", SearchIntents.EXTRA_QUERY, "", "saveToHistory", "", "onUnavailable", "Lkotlin/Function0;", "onListeningChanged", "Lkotlin/Function1;", "listening", "<init>", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V", "handler", "Landroid/os/Handler;", "recognizer", "Landroid/speech/SpeechRecognizer;", "bestQuery", "finished", "stopRunnable", "Ljava/lang/Runnable;", "start", "destroy", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "com/gunes/tv/VoiceSearchRecognizer$listener$1", "Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;", "extractQuery", "bundle", "Landroid/os/Bundle;", "finishWithBestQuery", "cleanup", "setListening", "value", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VoiceSearchRecognizer {
    private static final long FINALIZE_DELAY_MS = 150;
    private static final long PARTIAL_SETTLE_MS = 900;
    private String bestQuery;
    private final Context context;
    private boolean finished;
    private final Handler handler;
    private final VoiceSearchRecognizer$listener$1 listener;
    private boolean listening;
    private final Function1<Boolean, Unit> onListeningChanged;
    private final Function2<String, Boolean, Unit> onQuery;
    private final Function0<Unit> onUnavailable;
    private final String prompt;
    private SpeechRecognizer recognizer;
    private final Runnable stopRunnable;
    private final String tag;
    private static final Companion Companion = new Companion(null);
    public static final int $stable = 8;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v4, types: [com.gunes.tv.VoiceSearchRecognizer$listener$1] */
    public VoiceSearchRecognizer(Context context, String prompt, String tag, Function2<? super String, ? super Boolean, Unit> onQuery, Function0<Unit> onUnavailable, Function1<? super Boolean, Unit> onListeningChanged) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(prompt, "prompt");
        Intrinsics.checkNotNullParameter(tag, "tag");
        Intrinsics.checkNotNullParameter(onQuery, "onQuery");
        Intrinsics.checkNotNullParameter(onUnavailable, "onUnavailable");
        Intrinsics.checkNotNullParameter(onListeningChanged, "onListeningChanged");
        this.context = context;
        this.prompt = prompt;
        this.tag = tag;
        this.onQuery = onQuery;
        this.onUnavailable = onUnavailable;
        this.onListeningChanged = onListeningChanged;
        this.handler = new Handler(Looper.getMainLooper());
        this.bestQuery = "";
        this.stopRunnable = new Runnable() { // from class: com.gunes.tv.VoiceSearchRecognizer$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                VoiceSearchRecognizer.stopRunnable$lambda$0(this.f$0);
            }
        };
        this.listener = new RecognitionListener() { // from class: com.gunes.tv.VoiceSearchRecognizer$listener$1
            @Override // android.speech.RecognitionListener
            public void onBeginningOfSpeech() {
            }

            @Override // android.speech.RecognitionListener
            public void onBufferReceived(byte[] buffer) {
            }

            @Override // android.speech.RecognitionListener
            public void onEvent(int eventType, Bundle params) {
            }

            @Override // android.speech.RecognitionListener
            public void onRmsChanged(float rmsdB) {
            }

            @Override // android.speech.RecognitionListener
            public void onReadyForSpeech(Bundle params) {
                Log.d(this.this$0.tag, "Voice recognizer is ready");
            }

            @Override // android.speech.RecognitionListener
            public void onEndOfSpeech() {
                if (StringsKt.isBlank(this.this$0.bestQuery)) {
                    return;
                }
                this.this$0.handler.removeCallbacks(this.this$0.stopRunnable);
                this.this$0.handler.postDelayed(this.this$0.stopRunnable, 150L);
            }

            @Override // android.speech.RecognitionListener
            public void onError(int error) {
                Log.d(this.this$0.tag, "Voice recognizer error=" + error + " bestQuery=" + this.this$0.bestQuery);
                if (!StringsKt.isBlank(this.this$0.bestQuery)) {
                    this.this$0.finishWithBestQuery();
                    return;
                }
                this.this$0.cleanup();
                if (error == 5 || error == 8 || error == 9) {
                    this.this$0.onUnavailable.invoke();
                }
            }

            @Override // android.speech.RecognitionListener
            public void onResults(Bundle results) {
                String strExtractQuery = this.this$0.extractQuery(results);
                if (StringsKt.isBlank(strExtractQuery)) {
                    this.this$0.finishWithBestQuery();
                    return;
                }
                this.this$0.bestQuery = strExtractQuery;
                this.this$0.onQuery.invoke(strExtractQuery, true);
                this.this$0.cleanup();
            }

            @Override // android.speech.RecognitionListener
            public void onPartialResults(Bundle partialResults) {
                String strExtractQuery = this.this$0.extractQuery(partialResults);
                if (StringsKt.isBlank(strExtractQuery)) {
                    return;
                }
                this.this$0.bestQuery = strExtractQuery;
                this.this$0.onQuery.invoke(strExtractQuery, false);
                this.this$0.handler.removeCallbacks(this.this$0.stopRunnable);
                this.this$0.handler.postDelayed(this.this$0.stopRunnable, 900L);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void stopRunnable$lambda$0(VoiceSearchRecognizer voiceSearchRecognizer) {
        Object objM11376constructorimpl;
        Unit unit;
        if (voiceSearchRecognizer.finished) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            SpeechRecognizer speechRecognizer = voiceSearchRecognizer.recognizer;
            if (speechRecognizer != null) {
                speechRecognizer.stopListening();
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(voiceSearchRecognizer.tag, "Could not stop voice recognizer cleanly", thM11379exceptionOrNullimpl);
            voiceSearchRecognizer.finishWithBestQuery();
        }
    }

    public final void start() {
        if (!SpeechRecognizer.isRecognitionAvailable(this.context)) {
            this.onUnavailable.invoke();
            return;
        }
        destroy();
        this.finished = false;
        this.bestQuery = "";
        SpeechRecognizer speechRecognizerCreateSpeechRecognizer = SpeechRecognizer.createSpeechRecognizer(this.context);
        speechRecognizerCreateSpeechRecognizer.setRecognitionListener(this.listener);
        speechRecognizerCreateSpeechRecognizer.startListening(VoiceSearchIntentFactory.INSTANCE.create(this.context, this.prompt));
        this.recognizer = speechRecognizerCreateSpeechRecognizer;
        setListening(true);
    }

    public final void destroy() {
        this.handler.removeCallbacks(this.stopRunnable);
        this.finished = true;
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            speechRecognizer.cancel();
        }
        SpeechRecognizer speechRecognizer2 = this.recognizer;
        if (speechRecognizer2 != null) {
            speechRecognizer2.destroy();
        }
        this.recognizer = null;
        setListening(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String extractQuery(Bundle bundle) {
        ArrayList<String> stringArrayList;
        String str;
        String string = (bundle == null || (stringArrayList = bundle.getStringArrayList("results_recognition")) == null || (str = (String) CollectionsKt.firstOrNull((List) stringArrayList)) == null) ? null : StringsKt.trim((CharSequence) str).toString();
        return string == null ? "" : string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finishWithBestQuery() {
        if (!StringsKt.isBlank(this.bestQuery)) {
            this.onQuery.invoke(this.bestQuery, true);
        }
        cleanup();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cleanup() {
        this.handler.removeCallbacks(this.stopRunnable);
        this.finished = true;
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            speechRecognizer.destroy();
        }
        this.recognizer = null;
        setListening(false);
    }

    private final void setListening(boolean value) {
        if (this.listening == value) {
            return;
        }
        this.listening = value;
        this.onListeningChanged.invoke(Boolean.valueOf(value));
    }

    /* JADX INFO: compiled from: VoiceSearchRecognizer.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\b\u0082\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/VoiceSearchRecognizer$Companion;", "", "<init>", "()V", "PARTIAL_SETTLE_MS", "", "FINALIZE_DELAY_MS", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }
    }
}
