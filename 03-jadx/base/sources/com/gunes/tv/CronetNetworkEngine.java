package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import com.google.android.gms.net.CronetProviderInstaller;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.chromium.net.CronetEngine;
import org.chromium.net.CronetProvider;

/* JADX INFO: compiled from: CronetNetworkEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013J\u0014\u0010\u0014\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013J\u0006\u0010\u0015\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000RQ\u0010\u000b\u001aB\u0012\f\u0012\n \r*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \r*\u0004\u0018\u00010\t0\t \r* \u0012\f\u0012\n \r*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \r*\u0004\u0018\u00010\t0\t\u0018\u00010\f0\f¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/CronetNetworkEngine;", "", "<init>", "()V", "TAG", "", "cronetEngine", "Lorg/chromium/net/CronetEngine;", "initAttempted", "", "initLock", "cronetBypassHosts", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "kotlin.jvm.PlatformType", "getCronetBypassHosts", "()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "warmUp", "", "context", "Landroid/content/Context;", "getOrCreateEngine", "isCronetActive", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CronetNetworkEngine {
    private static final String TAG = "CronetNetworkEngine";
    private static volatile CronetEngine cronetEngine;
    private static volatile boolean initAttempted;
    public static final CronetNetworkEngine INSTANCE = new CronetNetworkEngine();
    private static final Object initLock = new Object();
    private static final ConcurrentHashMap.KeySetView<String, Boolean> cronetBypassHosts = ConcurrentHashMap.newKeySet();
    public static final int $stable = 8;

    private CronetNetworkEngine() {
    }

    public final ConcurrentHashMap.KeySetView<String, Boolean> getCronetBypassHosts() {
        return cronetBypassHosts;
    }

    public final void warmUp(Context context) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        final Context applicationContext = context.getApplicationContext();
        try {
            Result.Companion companion = Result.INSTANCE;
            CronetNetworkEngine cronetNetworkEngine = this;
            objM11376constructorimpl = Result.m11376constructorimpl(CronetProviderInstaller.installProvider(applicationContext).addOnCompleteListener(new OnCompleteListener() { // from class: com.gunes.tv.CronetNetworkEngine$$ExternalSyntheticLambda0
                @Override // com.google.android.gms.tasks.OnCompleteListener
                public final void onComplete(Task task) {
                    CronetNetworkEngine.warmUp$lambda$0$0(this.f$0, applicationContext, task);
                }
            }));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void warmUp$lambda$0$0(CronetNetworkEngine cronetNetworkEngine, Context context, Task it) {
        Intrinsics.checkNotNullParameter(it, "it");
        GunesTvApp.INSTANCE.getProcessScope();
        try {
            Result.Companion companion = Result.INSTANCE;
            Result.m11376constructorimpl(cronetNetworkEngine.getOrCreateEngine(context));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public static /* synthetic */ CronetEngine getOrCreateEngine$default(CronetNetworkEngine cronetNetworkEngine, Context context, int i, Object obj) {
        if ((i & 1) != 0) {
            context = null;
        }
        return cronetNetworkEngine.getOrCreateEngine(context);
    }

    public final CronetEngine getOrCreateEngine(Context context) {
        Context applicationContext;
        Object objM11376constructorimpl;
        Object next;
        String name;
        CronetEngine cronetEngine2 = cronetEngine;
        if (cronetEngine2 != null) {
            return cronetEngine2;
        }
        Object obj = null;
        if (initAttempted && context == null) {
            return null;
        }
        synchronized (initLock) {
            CronetEngine cronetEngine3 = cronetEngine;
            if (cronetEngine3 != null) {
                return cronetEngine3;
            }
            if (context != null && (applicationContext = context.getApplicationContext()) != null) {
                initAttempted = true;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    List<CronetProvider> allProviders = CronetProvider.getAllProviders(applicationContext);
                    Intrinsics.checkNotNullExpressionValue(allProviders, "getAllProviders(...)");
                    ArrayList arrayList = new ArrayList();
                    for (Object obj2 : allProviders) {
                        CronetProvider cronetProvider = (CronetProvider) obj2;
                        if (cronetProvider.isEnabled() && !Intrinsics.areEqual(cronetProvider.getName(), CronetProvider.PROVIDER_NAME_FALLBACK)) {
                            arrayList.add(obj2);
                        }
                    }
                    ArrayList arrayList2 = arrayList;
                    Iterator it = arrayList2.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        CronetProvider cronetProvider2 = (CronetProvider) next;
                        String name2 = cronetProvider2.getName();
                        Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                        if (StringsKt.contains((CharSequence) name2, (CharSequence) "Google-Play-Services", true)) {
                            break;
                        }
                        name = cronetProvider2.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    } while (!StringsKt.contains((CharSequence) name, (CharSequence) "App-Packaged", true));
                    CronetProvider cronetProvider3 = (CronetProvider) next;
                    if (cronetProvider3 == null) {
                        cronetProvider3 = (CronetProvider) CollectionsKt.firstOrNull((List) arrayList2);
                    }
                    if (cronetProvider3 == null) {
                        return null;
                    }
                    CronetEngine cronetEngineBuild = cronetProvider3.createBuilder().enableHttp2(true).enableQuic(false).enableBrotli(true).setUserAgent(BrowserIdentityProfile.INSTANCE.mobileUserAgent(applicationContext)).build();
                    cronetEngine = cronetEngineBuild;
                    Log.i(TAG, "✅ Gerçek CronetEngine aktif (" + cronetProvider3.getName() + " v" + cronetProvider3.getVersion() + ")");
                    objM11376constructorimpl = Result.m11376constructorimpl(cronetEngineBuild);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.w(TAG, "CronetEngine oluşturulamadı, OkHttp kullanılacak: " + thM11379exceptionOrNullimpl.getMessage());
                }
                if (!Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = objM11376constructorimpl;
                }
                return (CronetEngine) obj;
            }
            return null;
        }
    }

    public final boolean isCronetActive() {
        return cronetEngine != null;
    }
}
