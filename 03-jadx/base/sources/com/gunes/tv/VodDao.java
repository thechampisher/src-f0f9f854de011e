package com.gunes.tv;

import com.google.android.gms.actions.SearchIntents;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u001b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\bH\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0011\bg\u0018\u00002\u00020\u0001J\u0016\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H§@¢\u0006\u0002\u0010\u0006J\u0016\u0010\u0007\u001a\u00020\b2\u0006\u0010\u0004\u001a\u00020\u0005H§@¢\u0006\u0002\u0010\u0006J\u0014\u0010\t\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u000b0\nH'J\u0014\u0010\f\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\u000b0\nH'J\u0018\u0010\u000e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bH§@¢\u0006\u0002\u0010\u0013J\u001c\u0010\u0014\u001a\u00020\b2\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bH§@¢\u0006\u0002\u0010\u0016J\u001c\u0010\u0017\u001a\u00020\b2\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00190\u000bH§@¢\u0006\u0002\u0010\u0016J\u0016\u0010\u001a\u001a\u00020\b2\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00190\u000bH'J\u001c\u0010\u001b\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u0010H'J\u001c\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J0\u0010\u001e\u001a\u0010\u0012\f\u0012\n\u0012\u0006\u0012\u0004\u0018\u00010\u001f0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J&\u0010\"\u001a\u0010\u0012\f\u0012\n\u0012\u0006\u0012\u0004\u0018\u00010\u001f0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001fH'J6\u0010#\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010%J6\u0010&\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010%J6\u0010'\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010%J6\u0010(\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010%J.\u0010)\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010*J.\u0010+\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010*J.\u0010,\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010*J.\u0010-\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010*J6\u0010.\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J6\u0010/\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J6\u00100\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J6\u00101\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J.\u00102\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J.\u00103\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J.\u00104\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J.\u00105\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001c0\u000b0\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001fH'J,\u00106\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u00107\u001a\u00020\u001fH§@¢\u0006\u0002\u0010*J$\u00108\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u00107\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J \u0010:\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010;0\n2\u0006\u0010<\u001a\u00020\u001f2\u0006\u0010\u000f\u001a\u00020\u0010H'J\u0016\u0010=\u001a\u00020\b2\u0006\u0010>\u001a\u00020?H§@¢\u0006\u0002\u0010@J\u001c\u0010A\u001a\u00020\b2\f\u0010B\u001a\b\u0012\u0004\u0012\u00020?0\u000bH§@¢\u0006\u0002\u0010\u0016J\u0018\u0010C\u001a\u0004\u0018\u00010?2\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ \u0010E\u001a\u0004\u0018\u00010?2\u0006\u0010F\u001a\u00020\u001f2\u0006\u0010G\u001a\u00020\u001fH§@¢\u0006\u0002\u0010HJ\u0018\u0010I\u001a\u0004\u0018\u00010?2\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ\u0016\u0010J\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u0016\u0010K\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u0016\u0010L\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\u0010H\u0097@¢\u0006\u0002\u0010\u0011J\u0014\u0010M\u001a\b\u0012\u0004\u0012\u00020?0\u000bH§@¢\u0006\u0002\u0010\u0013J\u001e\u0010N\u001a\b\u0012\u0004\u0012\u00020?0\u000b2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u001c\u0010P\u001a\b\u0012\u0004\u0012\u00020?0\u000b2\u0006\u0010Q\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ\u0018\u0010R\u001a\u0004\u0018\u00010\u00192\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ \u0010S\u001a\u0004\u0018\u00010\u00192\u0006\u0010F\u001a\u00020\u001f2\u0006\u0010G\u001a\u00020\u001fH§@¢\u0006\u0002\u0010HJ(\u0010T\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010F\u001a\u00020\u001f2\u0006\u0010G\u001a\u00020\u001fH§@¢\u0006\u0002\u0010*J\"\u0010U\u001a\b\u0012\u0004\u0012\u00020\u00190\u000b2\f\u0010V\u001a\b\u0012\u0004\u0012\u00020\u001f0\u000bH§@¢\u0006\u0002\u0010\u0016J*\u0010W\u001a\b\u0012\u0004\u0012\u00020\u00190\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\f\u0010V\u001a\b\u0012\u0004\u0012\u00020\u001f0\u000bH§@¢\u0006\u0002\u0010XJ \u0010Y\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J\u0018\u0010Z\u001a\u0004\u0018\u00010\u00192\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ \u0010[\u001a\u0004\u0018\u00010\u00192\u0006\u0010Q\u001a\u00020\u001f2\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\\J\u0018\u0010]\u001a\u0004\u0018\u00010\u00192\u0006\u0010Q\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ$\u0010^\u001a\b\u0012\u0004\u0012\u00020\u00190\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010_\u001a\u00020\u0010H§@¢\u0006\u0002\u0010`J\u0016\u0010a\u001a\u00020\b2\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u0010DJ\u001c\u0010b\u001a\b\u0012\u0004\u0012\u00020\u001f0\u000b2\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J@\u0010c\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010dJ@\u0010e\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010dJ@\u0010f\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010dJ@\u0010g\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\u0006\u0010$\u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010dJ8\u0010h\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010iJ8\u0010j\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010iJ8\u0010k\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010iJ8\u0010l\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020\u001f2\b\u0010!\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010iJ \u0001\u0010m\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010n\u001a\u00020\u001f2\u0006\u0010o\u001a\u00020\u001f2\b\b\u0002\u0010p\u001a\u00020\u001f2\b\b\u0002\u0010q\u001a\u00020\u001f2\n\b\u0002\u0010r\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010s\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010t\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010u\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010v\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010w\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010x\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010y\u001a\u0004\u0018\u00010\u001fH§@¢\u0006\u0002\u0010zJ\u0089\u0001\u0010{\u001a\b\u0012\u0004\u0012\u00020\u001c0\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\b\u0010|\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010}\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010~\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010\u007f\u001a\u0004\u0018\u00010\u001f2\u000b\b\u0002\u0010\u0080\u0001\u001a\u0004\u0018\u00010\u001f2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\u001f2\u000b\b\u0002\u0010\u0082\u0001\u001a\u0004\u0018\u00010\u001f2\u000b\b\u0002\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u001f2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0003\u0010\u0084\u0001J%\u0010\u0085\u0001\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\u00102\f\u0010V\u001a\b\u0012\u0004\u0012\u00020\u001f0\u000bH§@¢\u0006\u0002\u0010XJ\u0017\u0010\u0086\u0001\u001a\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u0018\u0010\u0087\u0001\u001a\u00030\u0088\u00012\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u0019\u0010\u0089\u0001\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u000f\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\u001a\u0010\u008a\u0001\u001a\u00020\b2\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H§@¢\u0006\u0003\u0010\u008d\u0001J\u001e\u0010\u008e\u0001\u001a\u00020\b2\r\u0010\u0018\u001a\t\u0012\u0005\u0012\u00030\u008c\u00010\u000bH§@¢\u0006\u0002\u0010\u0016J\u001f\u0010\u008f\u0001\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J\u0016\u0010\u0090\u0001\u001a\t\u0012\u0005\u0012\u00030\u008c\u00010\u000bH§@¢\u0006\u0002\u0010\u0013J \u0010\u0091\u0001\u001a\t\u0012\u0005\u0012\u00030\u008c\u00010\u000b2\b\b\u0002\u0010O\u001a\u00020\u0010H§@¢\u0006\u0002\u0010\u0011J\"\u0010\u0092\u0001\u001a\u0005\u0018\u00010\u008c\u00012\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J*\u0010\u0093\u0001\u001a\u0005\u0018\u00010\u008c\u00012\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010F\u001a\u00020\u001f2\u0006\u0010G\u001a\u00020\u001fH§@¢\u0006\u0002\u0010*J\"\u0010\u0094\u0001\u001a\u0005\u0018\u00010\u008c\u00012\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J\u001f\u0010\u0095\u0001\u001a\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J!\u0010\u0096\u0001\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u001fH§@¢\u0006\u0002\u00109J.\u0010\u0097\u0001\u001a\b\u0012\u0004\u0012\u00020\u00190\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0007\u0010\u0098\u0001\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001fH§@¢\u0006\u0002\u0010*J\u000f\u0010\u0099\u0001\u001a\u00020\bH§@¢\u0006\u0002\u0010\u0013J\u000f\u0010\u009a\u0001\u001a\u00020\bH§@¢\u0006\u0002\u0010\u0013J\u000f\u0010\u009b\u0001\u001a\u00020\bH§@¢\u0006\u0002\u0010\u0013J\u000f\u0010\u009c\u0001\u001a\u00020\bH§@¢\u0006\u0002\u0010\u0013¨\u0006\u009d\u0001À\u0006\u0003"}, d2 = {"Lcom/gunes/tv/VodDao;", "", "insertVodSource", "", "source", "Lcom/gunes/tv/VodSource;", "(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "updateVodSource", "", "getAllSources", "Lkotlinx/coroutines/flow/Flow;", "", "getAllSourceCardSummaries", "Lcom/gunes/tv/VodSourceCardSummary;", "getSourceById", "sourceId", "", "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllSourcesList", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertVodSources", "sources", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertAllItems", FirebaseAnalytics.Param.ITEMS, "Lcom/gunes/tv/VodItem;", "insertAllItemsSync", "getItemsForSource", "Lcom/gunes/tv/VodListSummary;", "getSearchItemsForSource", "getDistinctCategories", "", "type", "platform", "getDistinctPlatforms", "getItemsByCategoryAsc", "categoryName", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsByCategoryDesc", "getItemsByCategoryDateDesc", "getItemsByCategoryDateAsc", "getItemsWithNoCategoryAsc", "(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsWithNoCategoryDesc", "getItemsWithNoCategoryDateDesc", "getItemsWithNoCategoryDateAsc", "getItemsByCategoryAscFlow", "getItemsByCategoryDescFlow", "getItemsByCategoryDateDescFlow", "getItemsByCategoryDateAscFlow", "getItemsWithNoCategoryAscFlow", "getItemsWithNoCategoryDescFlow", "getItemsWithNoCategoryDateDescFlow", "getItemsWithNoCategoryDateAscFlow", "searchVodItems", SearchIntents.EXTRA_QUERY, "searchVodByName", "(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getVodItemWithSource", "Lcom/gunes/tv/VodItemWithSource;", "streamId", "updatePlaybackState", RemoteConfigConstants.ResponseFieldKey.STATE, "Lcom/gunes/tv/PlaybackState;", "(Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertPlaybackStates", "states", "getPlaybackState", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getPlaybackStateByStreamIdRange", "low", "high", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getPlaybackStateByStreamIdFamily", "deleteSourceById", "deleteItemsBySourceId", "deleteSourceAndItsContent", "getAllPlaybackStates", "getRecentValidPlaybackStates", "limit", "getPlaybackStatesByPrefix", "prefix", "getVodItemByStreamId", "getVodItemByStreamIdRange", "getVodItemBySourceAndStreamIdRange", "getVodItemsByStreamIds", "streamIds", "getVodItemsBySourceAndStreamIds", "(ILjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getVodItemByStreamIdFamily", "getVodItemByStreamIdFamilyAnySource", "getVodItemByStreamIdPrefix", "(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getVodItemByStreamIdPrefixAnySource", "getVodItemsByInternalId", "internalId", "(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deletePlaybackState", "getAllStreamIdsForSource", "getItemsByCategoryPreviewAsc", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsByCategoryPreviewDesc", "getItemsByCategoryPreviewDateDesc", "getItemsByCategoryPreviewDateAsc", "getItemsWithNoCategoryPreviewAsc", "(ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsWithNoCategoryPreviewDesc", "getItemsWithNoCategoryPreviewDateDesc", "getItemsWithNoCategoryPreviewDateAsc", "searchVodByTokensFast", "term1", "altTerm1", "trTerm1", "trTitleTerm1", "term2", "altTerm2", "trTerm2", "trTitleTerm2", "term3", "altTerm3", "trTerm3", "trTitleTerm3", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "searchVodFuzzyCandidates", "p1", "p2", "p3", "p4", "p5", "p6", "p7", "p8", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deleteItemsByStreamIds", "getItemCountForSource", "getTypeCountsForSource", "Lcom/gunes/tv/VodTypeCounts;", "getMaxAddedTimestampForSource", "insertWatchlistItem", "item", "Lcom/gunes/tv/WatchlistItem;", "(Lcom/gunes/tv/WatchlistItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertWatchlistItems", "removeWatchlistItem", "getAllWatchlistItems", "getRecentWatchlistItems", "getWatchlistItemBySourceAndStreamId", "getWatchlistItemBySourceAndStreamIdRange", "getWatchlistItemByStreamIdFamily", "isInWatchlist", "getVodItemBySourceAndStreamId", "getVodItemsBySourceNameAndType", "name", "clearAllVodItems", "clearAllVodSources", "clearAllPlaybackStates", "clearAllWatchlistItems", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface VodDao {

    /* JADX INFO: renamed from: com.gunes.tv.VodDao$deleteSourceAndItsContent$1, reason: invalid class name */
    /* JADX INFO: compiled from: Database.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDao", f = "Database.kt", i = {0, 0, 1, 1}, l = {557, 558}, m = "deleteSourceAndItsContent$suspendImpl", n = {"$this", "sourceId", "$this", "sourceId"}, s = {"L$0", "I$0", "L$0", "I$0"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodDao.deleteSourceAndItsContent$suspendImpl(VodDao.this, 0, this);
        }
    }

    Object clearAllPlaybackStates(Continuation<? super Unit> continuation);

    Object clearAllVodItems(Continuation<? super Unit> continuation);

    Object clearAllVodSources(Continuation<? super Unit> continuation);

    Object clearAllWatchlistItems(Continuation<? super Unit> continuation);

    Object deleteItemsBySourceId(int i, Continuation<? super Unit> continuation);

    Object deleteItemsByStreamIds(int i, List<String> list, Continuation<? super Unit> continuation);

    Object deletePlaybackState(String str, Continuation<? super Unit> continuation);

    default Object deleteSourceAndItsContent(int i, Continuation<? super Unit> continuation) {
        return deleteSourceAndItsContent$suspendImpl(this, i, continuation);
    }

    Object deleteSourceById(int i, Continuation<? super Unit> continuation);

    Object getAllPlaybackStates(Continuation<? super List<PlaybackState>> continuation);

    Flow<List<VodSourceCardSummary>> getAllSourceCardSummaries();

    Flow<List<VodSource>> getAllSources();

    Object getAllSourcesList(Continuation<? super List<VodSource>> continuation);

    Object getAllStreamIdsForSource(int i, Continuation<? super List<String>> continuation);

    Object getAllWatchlistItems(Continuation<? super List<WatchlistItem>> continuation);

    Flow<List<String>> getDistinctCategories(int sourceId, String type, String platform);

    Flow<List<String>> getDistinctPlatforms(int sourceId, String type);

    Object getItemCountForSource(int i, Continuation<? super Integer> continuation);

    Object getItemsByCategoryAsc(int i, String str, String str2, String str3, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsByCategoryAscFlow(int sourceId, String type, String categoryName, String platform);

    Object getItemsByCategoryDateAsc(int i, String str, String str2, String str3, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsByCategoryDateAscFlow(int sourceId, String type, String categoryName, String platform);

    Object getItemsByCategoryDateDesc(int i, String str, String str2, String str3, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsByCategoryDateDescFlow(int sourceId, String type, String categoryName, String platform);

    Object getItemsByCategoryDesc(int i, String str, String str2, String str3, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsByCategoryDescFlow(int sourceId, String type, String categoryName, String platform);

    Object getItemsByCategoryPreviewAsc(int i, String str, String str2, String str3, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getItemsByCategoryPreviewDateAsc(int i, String str, String str2, String str3, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getItemsByCategoryPreviewDateDesc(int i, String str, String str2, String str3, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getItemsByCategoryPreviewDesc(int i, String str, String str2, String str3, int i2, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsForSource(int sourceId);

    Object getItemsWithNoCategoryAsc(int i, String str, String str2, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsWithNoCategoryAscFlow(int sourceId, String type, String platform);

    Object getItemsWithNoCategoryDateAsc(int i, String str, String str2, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsWithNoCategoryDateAscFlow(int sourceId, String type, String platform);

    Object getItemsWithNoCategoryDateDesc(int i, String str, String str2, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsWithNoCategoryDateDescFlow(int sourceId, String type, String platform);

    Object getItemsWithNoCategoryDesc(int i, String str, String str2, Continuation<? super List<VodListSummary>> continuation);

    Flow<List<VodListSummary>> getItemsWithNoCategoryDescFlow(int sourceId, String type, String platform);

    Object getItemsWithNoCategoryPreviewAsc(int i, String str, String str2, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getItemsWithNoCategoryPreviewDateAsc(int i, String str, String str2, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getItemsWithNoCategoryPreviewDateDesc(int i, String str, String str2, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getItemsWithNoCategoryPreviewDesc(int i, String str, String str2, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object getMaxAddedTimestampForSource(int i, Continuation<? super Long> continuation);

    Object getPlaybackState(String str, Continuation<? super PlaybackState> continuation);

    Object getPlaybackStateByStreamIdFamily(String str, Continuation<? super PlaybackState> continuation);

    Object getPlaybackStateByStreamIdRange(String str, String str2, Continuation<? super PlaybackState> continuation);

    Object getPlaybackStatesByPrefix(String str, Continuation<? super List<PlaybackState>> continuation);

    Object getRecentValidPlaybackStates(int i, Continuation<? super List<PlaybackState>> continuation);

    Object getRecentWatchlistItems(int i, Continuation<? super List<WatchlistItem>> continuation);

    Object getSearchItemsForSource(int i, Continuation<? super List<VodListSummary>> continuation);

    Object getSourceById(int i, Continuation<? super VodSource> continuation);

    Object getTypeCountsForSource(int i, Continuation<? super VodTypeCounts> continuation);

    Object getVodItemBySourceAndStreamId(int i, String str, Continuation<? super VodItem> continuation);

    Object getVodItemBySourceAndStreamIdRange(int i, String str, String str2, Continuation<? super VodItem> continuation);

    Object getVodItemByStreamId(String str, Continuation<? super VodItem> continuation);

    Object getVodItemByStreamIdFamily(int i, String str, Continuation<? super VodItem> continuation);

    Object getVodItemByStreamIdFamilyAnySource(String str, Continuation<? super VodItem> continuation);

    Object getVodItemByStreamIdPrefix(String str, int i, Continuation<? super VodItem> continuation);

    Object getVodItemByStreamIdPrefixAnySource(String str, Continuation<? super VodItem> continuation);

    Object getVodItemByStreamIdRange(String str, String str2, Continuation<? super VodItem> continuation);

    Flow<VodItemWithSource> getVodItemWithSource(String streamId, int sourceId);

    Object getVodItemsByInternalId(int i, int i2, Continuation<? super List<VodItem>> continuation);

    Object getVodItemsBySourceAndStreamIds(int i, List<String> list, Continuation<? super List<VodItem>> continuation);

    Object getVodItemsBySourceNameAndType(int i, String str, String str2, Continuation<? super List<VodItem>> continuation);

    Object getVodItemsByStreamIds(List<String> list, Continuation<? super List<VodItem>> continuation);

    Object getWatchlistItemBySourceAndStreamId(int i, String str, Continuation<? super WatchlistItem> continuation);

    Object getWatchlistItemBySourceAndStreamIdRange(int i, String str, String str2, Continuation<? super WatchlistItem> continuation);

    Object getWatchlistItemByStreamIdFamily(int i, String str, Continuation<? super WatchlistItem> continuation);

    Object insertAllItems(List<VodItem> list, Continuation<? super Unit> continuation);

    void insertAllItemsSync(List<VodItem> items);

    Object insertPlaybackStates(List<PlaybackState> list, Continuation<? super Unit> continuation);

    Object insertVodSource(VodSource vodSource, Continuation<? super Long> continuation);

    Object insertVodSources(List<VodSource> list, Continuation<? super Unit> continuation);

    Object insertWatchlistItem(WatchlistItem watchlistItem, Continuation<? super Unit> continuation);

    Object insertWatchlistItems(List<WatchlistItem> list, Continuation<? super Unit> continuation);

    Object isInWatchlist(int i, String str, Continuation<? super Integer> continuation);

    Object removeWatchlistItem(int i, String str, Continuation<? super Unit> continuation);

    Object searchVodByName(int i, String str, Continuation<? super List<VodListSummary>> continuation);

    Object searchVodByTokensFast(int i, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, Continuation<? super List<VodListSummary>> continuation);

    Object searchVodFuzzyCandidates(int i, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, int i2, Continuation<? super List<VodListSummary>> continuation);

    Object searchVodItems(int i, String str, String str2, Continuation<? super List<VodListSummary>> continuation);

    Object updatePlaybackState(PlaybackState playbackState, Continuation<? super Unit> continuation);

    Object updateVodSource(VodSource vodSource, Continuation<? super Unit> continuation);

    /* JADX INFO: compiled from: Database.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final class DefaultImpls {
        @Deprecated
        public static Object deleteSourceAndItsContent(VodDao vodDao, int i, Continuation<? super Unit> continuation) {
            return VodDao.super.deleteSourceAndItsContent(i, continuation);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0063, code lost:
    
        if (r5.deleteSourceById(r6, r0) == r1) goto L21;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static /* synthetic */ java.lang.Object deleteSourceAndItsContent$suspendImpl(com.gunes.tv.VodDao r5, int r6, kotlin.coroutines.Continuation<? super kotlin.Unit> r7) {
        /*
            boolean r0 = r7 instanceof com.gunes.tv.VodDao.AnonymousClass1
            if (r0 == 0) goto L14
            r0 = r7
            com.gunes.tv.VodDao$deleteSourceAndItsContent$1 r0 = (com.gunes.tv.VodDao.AnonymousClass1) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r1 = r1 & r2
            if (r1 == 0) goto L14
            int r7 = r0.label
            int r7 = r7 - r2
            r0.label = r7
            goto L19
        L14:
            com.gunes.tv.VodDao$deleteSourceAndItsContent$1 r0 = new com.gunes.tv.VodDao$deleteSourceAndItsContent$1
            r0.<init>(r7)
        L19:
            java.lang.Object r7 = r0.result
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 2
            r4 = 1
            if (r2 == 0) goto L45
            if (r2 == r4) goto L3b
            if (r2 != r3) goto L33
            int r5 = r0.I$0
            java.lang.Object r5 = r0.L$0
            com.gunes.tv.VodDao r5 = (com.gunes.tv.VodDao) r5
            kotlin.ResultKt.throwOnFailure(r7)
            goto L66
        L33:
            java.lang.IllegalStateException r5 = new java.lang.IllegalStateException
            java.lang.String r6 = "call to 'resume' before 'invoke' with coroutine"
            r5.<init>(r6)
            throw r5
        L3b:
            int r6 = r0.I$0
            java.lang.Object r5 = r0.L$0
            com.gunes.tv.VodDao r5 = (com.gunes.tv.VodDao) r5
            kotlin.ResultKt.throwOnFailure(r7)
            goto L55
        L45:
            kotlin.ResultKt.throwOnFailure(r7)
            r0.L$0 = r5
            r0.I$0 = r6
            r0.label = r4
            java.lang.Object r7 = r5.deleteItemsBySourceId(r6, r0)
            if (r7 != r1) goto L55
            goto L65
        L55:
            java.lang.Object r7 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r5)
            r0.L$0 = r7
            r0.I$0 = r6
            r0.label = r3
            java.lang.Object r5 = r5.deleteSourceById(r6, r0)
            if (r5 != r1) goto L66
        L65:
            return r1
        L66:
            kotlin.Unit r5 = kotlin.Unit.INSTANCE
            return r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDao.deleteSourceAndItsContent$suspendImpl(com.gunes.tv.VodDao, int, kotlin.coroutines.Continuation):java.lang.Object");
    }

    static /* synthetic */ Object getRecentValidPlaybackStates$default(VodDao vodDao, int i, Continuation continuation, int i2, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getRecentValidPlaybackStates");
        }
        if ((i2 & 1) != 0) {
            i = 40;
        }
        return vodDao.getRecentValidPlaybackStates(i, continuation);
    }

    static /* synthetic */ Object getItemsByCategoryPreviewAsc$default(VodDao vodDao, int i, String str, String str2, String str3, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsByCategoryPreviewAsc");
        }
        if ((i3 & 16) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsByCategoryPreviewAsc(i, str, str2, str3, i2, continuation);
    }

    static /* synthetic */ Object getItemsByCategoryPreviewDesc$default(VodDao vodDao, int i, String str, String str2, String str3, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsByCategoryPreviewDesc");
        }
        if ((i3 & 16) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsByCategoryPreviewDesc(i, str, str2, str3, i2, continuation);
    }

    static /* synthetic */ Object getItemsByCategoryPreviewDateDesc$default(VodDao vodDao, int i, String str, String str2, String str3, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsByCategoryPreviewDateDesc");
        }
        if ((i3 & 16) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsByCategoryPreviewDateDesc(i, str, str2, str3, i2, continuation);
    }

    static /* synthetic */ Object getItemsByCategoryPreviewDateAsc$default(VodDao vodDao, int i, String str, String str2, String str3, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsByCategoryPreviewDateAsc");
        }
        if ((i3 & 16) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsByCategoryPreviewDateAsc(i, str, str2, str3, i2, continuation);
    }

    static /* synthetic */ Object getItemsWithNoCategoryPreviewAsc$default(VodDao vodDao, int i, String str, String str2, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsWithNoCategoryPreviewAsc");
        }
        if ((i3 & 8) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsWithNoCategoryPreviewAsc(i, str, str2, i2, continuation);
    }

    static /* synthetic */ Object getItemsWithNoCategoryPreviewDesc$default(VodDao vodDao, int i, String str, String str2, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsWithNoCategoryPreviewDesc");
        }
        if ((i3 & 8) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsWithNoCategoryPreviewDesc(i, str, str2, i2, continuation);
    }

    static /* synthetic */ Object getItemsWithNoCategoryPreviewDateDesc$default(VodDao vodDao, int i, String str, String str2, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsWithNoCategoryPreviewDateDesc");
        }
        if ((i3 & 8) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsWithNoCategoryPreviewDateDesc(i, str, str2, i2, continuation);
    }

    static /* synthetic */ Object getItemsWithNoCategoryPreviewDateAsc$default(VodDao vodDao, int i, String str, String str2, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getItemsWithNoCategoryPreviewDateAsc");
        }
        if ((i3 & 8) != 0) {
            i2 = 40;
        }
        return vodDao.getItemsWithNoCategoryPreviewDateAsc(i, str, str2, i2, continuation);
    }

    static /* synthetic */ Object searchVodByTokensFast$default(VodDao vodDao, int i, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, Continuation continuation, int i2, Object obj) {
        if (obj == null) {
            return vodDao.searchVodByTokensFast(i, str, str2, (i2 & 8) != 0 ? str : str3, (i2 & 16) != 0 ? str : str4, (i2 & 32) != 0 ? null : str5, (i2 & 64) != 0 ? null : str6, (i2 & 128) != 0 ? null : str7, (i2 & 256) != 0 ? null : str8, (i2 & 512) != 0 ? null : str9, (i2 & 1024) != 0 ? null : str10, (i2 & 2048) != 0 ? null : str11, (i2 & 4096) != 0 ? null : str12, continuation);
        }
        throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: searchVodByTokensFast");
    }

    static /* synthetic */ Object searchVodFuzzyCandidates$default(VodDao vodDao, int i, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, int i2, Continuation continuation, int i3, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: searchVodFuzzyCandidates");
        }
        if ((i3 & 4) != 0) {
            str2 = null;
        }
        if ((i3 & 8) != 0) {
            str3 = null;
        }
        if ((i3 & 16) != 0) {
            str4 = null;
        }
        if ((i3 & 32) != 0) {
            str5 = null;
        }
        if ((i3 & 64) != 0) {
            str6 = null;
        }
        if ((i3 & 128) != 0) {
            str7 = null;
        }
        if ((i3 & 256) != 0) {
            str8 = null;
        }
        if ((i3 & 512) != 0) {
            i2 = 150;
        }
        return vodDao.searchVodFuzzyCandidates(i, str, str2, str3, str4, str5, str6, str7, str8, i2, continuation);
    }

    static /* synthetic */ Object getRecentWatchlistItems$default(VodDao vodDao, int i, Continuation continuation, int i2, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getRecentWatchlistItems");
        }
        if ((i2 & 1) != 0) {
            i = 40;
        }
        return vodDao.getRecentWatchlistItems(i, continuation);
    }
}
