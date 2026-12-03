package com.gunes.tv;

import androidx.autofill.HintConstants;
import androidx.collection.LongSparseArray;
import androidx.room.EntityDeleteOrUpdateAdapter;
import androidx.room.EntityInsertAdapter;
import androidx.room.RoomDatabase;
import androidx.room.coroutines.FlowUtil;
import androidx.room.util.DBUtil;
import androidx.room.util.RelationUtil;
import androidx.room.util.SQLiteStatementUtil;
import androidx.room.util.StringUtil;
import androidx.sqlite.SQLiteConnection;
import androidx.sqlite.SQLiteStatement;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.actions.SearchIntents;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KClass;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: compiled from: VodDao_Impl.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0096\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0010\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u001b\n\u0002\u0018\u0002\n\u0002\bA\n\u0002\u0018\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u0000 °\u00012\u00020\u0001:\u0002°\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\bH\u0096@¢\u0006\u0002\u0010\u0017J\u001c\u0010\u0018\u001a\u00020\u00192\f\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\b0\u001bH\u0096@¢\u0006\u0002\u0010\u001cJ\u001c\u0010\u001d\u001a\u00020\u00192\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\r0\u001bH\u0096@¢\u0006\u0002\u0010\u001cJ\u0016\u0010\u001f\u001a\u00020\u00192\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\r0\u001bH\u0016J\u0016\u0010 \u001a\u00020\u00192\u0006\u0010!\u001a\u00020\u000fH\u0096@¢\u0006\u0002\u0010\"J\u001c\u0010#\u001a\u00020\u00192\f\u0010$\u001a\b\u0012\u0004\u0012\u00020\u000f0\u001bH\u0096@¢\u0006\u0002\u0010\u001cJ\u0016\u0010%\u001a\u00020\u00192\u0006\u0010&\u001a\u00020\u0011H\u0096@¢\u0006\u0002\u0010'J\u001c\u0010(\u001a\u00020\u00192\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u00110\u001bH\u0096@¢\u0006\u0002\u0010\u001cJ\u0016\u0010)\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\bH\u0096@¢\u0006\u0002\u0010\u0017J\u0016\u0010*\u001a\u00020\u00192\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0014\u0010.\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u001b0/H\u0016J\u0014\u00100\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002010\u001b0/H\u0016J\u0018\u00102\u001a\u0004\u0018\u00010\b2\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0014\u00103\u001a\b\u0012\u0004\u0012\u00020\b0\u001bH\u0096@¢\u0006\u0002\u00104J\u001c\u00105\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,H\u0016J\u001c\u00107\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J0\u00108\u001a\u0010\u0012\f\u0012\n\u0012\u0006\u0012\u0004\u0018\u0001090\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J&\u0010<\u001a\u0010\u0012\f\u0012\n\u0012\u0006\u0012\u0004\u0018\u0001090\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u000209H\u0016J6\u0010=\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010?J6\u0010@\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010?J6\u0010A\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010?J6\u0010B\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010?J.\u0010C\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010DJ.\u0010E\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010DJ.\u0010F\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010DJ.\u0010G\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0002\u0010DJ6\u0010H\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J6\u0010I\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J6\u0010J\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J6\u0010K\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J.\u0010L\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J.\u0010M\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J.\u0010N\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J.\u0010O\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002060\u001b0/2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u000109H\u0016J,\u0010P\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010Q\u001a\u000209H\u0096@¢\u0006\u0002\u0010DJ$\u0010R\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010Q\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ \u0010T\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010U0/2\u0006\u0010V\u001a\u0002092\u0006\u0010+\u001a\u00020,H\u0016J\u0018\u0010W\u001a\u0004\u0018\u00010\u000f2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ \u0010Y\u001a\u0004\u0018\u00010\u000f2\u0006\u0010Z\u001a\u0002092\u0006\u0010[\u001a\u000209H\u0096@¢\u0006\u0002\u0010\\J\u0018\u0010]\u001a\u0004\u0018\u00010\u000f2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ\u0014\u0010^\u001a\b\u0012\u0004\u0012\u00020\u000f0\u001bH\u0096@¢\u0006\u0002\u00104J\u001c\u0010_\u001a\b\u0012\u0004\u0012\u00020\u000f0\u001b2\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u001c\u0010a\u001a\b\u0012\u0004\u0012\u00020\u000f0\u001b2\u0006\u0010b\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ\u0018\u0010c\u001a\u0004\u0018\u00010\r2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ \u0010d\u001a\u0004\u0018\u00010\r2\u0006\u0010Z\u001a\u0002092\u0006\u0010[\u001a\u000209H\u0096@¢\u0006\u0002\u0010\\J(\u0010e\u001a\u0004\u0018\u00010\r2\u0006\u0010+\u001a\u00020,2\u0006\u0010Z\u001a\u0002092\u0006\u0010[\u001a\u000209H\u0096@¢\u0006\u0002\u0010DJ\"\u0010f\u001a\b\u0012\u0004\u0012\u00020\r0\u001b2\f\u0010g\u001a\b\u0012\u0004\u0012\u0002090\u001bH\u0096@¢\u0006\u0002\u0010\u001cJ*\u0010h\u001a\b\u0012\u0004\u0012\u00020\r0\u001b2\u0006\u0010+\u001a\u00020,2\f\u0010g\u001a\b\u0012\u0004\u0012\u0002090\u001bH\u0096@¢\u0006\u0002\u0010iJ \u0010j\u001a\u0004\u0018\u00010\r2\u0006\u0010+\u001a\u00020,2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ\u0018\u0010k\u001a\u0004\u0018\u00010\r2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ \u0010l\u001a\u0004\u0018\u00010\r2\u0006\u0010b\u001a\u0002092\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010mJ\u0018\u0010n\u001a\u0004\u0018\u00010\r2\u0006\u0010b\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ$\u0010o\u001a\b\u0012\u0004\u0012\u00020\r0\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010p\u001a\u00020,H\u0096@¢\u0006\u0002\u0010qJ\u001c\u0010r\u001a\b\u0012\u0004\u0012\u0002090\u001b2\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J>\u0010s\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010tJ>\u0010u\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010tJ>\u0010v\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010tJ>\u0010w\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\u0006\u0010>\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010tJ6\u0010x\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010yJ6\u0010z\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010yJ6\u0010{\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010yJ6\u0010|\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010:\u001a\u0002092\b\u0010;\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010yJ\u0097\u0001\u0010}\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\u0006\u0010~\u001a\u0002092\u0006\u0010\u007f\u001a\u0002092\u0007\u0010\u0080\u0001\u001a\u0002092\u0007\u0010\u0081\u0001\u001a\u0002092\t\u0010\u0082\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0083\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0084\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0085\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0086\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0087\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0088\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0089\u0001\u001a\u0004\u0018\u000109H\u0096@¢\u0006\u0003\u0010\u008a\u0001J~\u0010\u008b\u0001\u001a\b\u0012\u0004\u0012\u0002060\u001b2\u0006\u0010+\u001a\u00020,2\t\u0010\u008c\u0001\u001a\u0004\u0018\u0001092\t\u0010\u008d\u0001\u001a\u0004\u0018\u0001092\t\u0010\u008e\u0001\u001a\u0004\u0018\u0001092\t\u0010\u008f\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0090\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0091\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0092\u0001\u001a\u0004\u0018\u0001092\t\u0010\u0093\u0001\u001a\u0004\u0018\u0001092\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0003\u0010\u0094\u0001J\u0017\u0010\u0095\u0001\u001a\u00020,2\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0018\u0010\u0096\u0001\u001a\u00030\u0097\u00012\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0019\u0010\u0098\u0001\u001a\u0004\u0018\u00010\u00152\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0015\u0010\u0099\u0001\u001a\b\u0012\u0004\u0012\u00020\u00110\u001bH\u0096@¢\u0006\u0002\u00104J\u001d\u0010\u009a\u0001\u001a\b\u0012\u0004\u0012\u00020\u00110\u001b2\u0006\u0010`\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J!\u0010\u009b\u0001\u001a\u0004\u0018\u00010\u00112\u0006\u0010+\u001a\u00020,2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ)\u0010\u009c\u0001\u001a\u0004\u0018\u00010\u00112\u0006\u0010+\u001a\u00020,2\u0006\u0010Z\u001a\u0002092\u0006\u0010[\u001a\u000209H\u0096@¢\u0006\u0002\u0010DJ!\u0010\u009d\u0001\u001a\u0004\u0018\u00010\u00112\u0006\u0010+\u001a\u00020,2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ\u001f\u0010\u009e\u0001\u001a\u00020,2\u0006\u0010+\u001a\u00020,2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ!\u0010\u009f\u0001\u001a\u0004\u0018\u00010\r2\u0006\u0010+\u001a\u00020,2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ.\u0010 \u0001\u001a\b\u0012\u0004\u0012\u00020\r0\u001b2\u0006\u0010+\u001a\u00020,2\u0007\u0010¡\u0001\u001a\u0002092\u0006\u0010:\u001a\u000209H\u0096@¢\u0006\u0002\u0010DJ\u0017\u0010¢\u0001\u001a\u00020\u00192\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0017\u0010£\u0001\u001a\u00020\u00192\u0006\u0010+\u001a\u00020,H\u0096@¢\u0006\u0002\u0010-J\u0017\u0010¤\u0001\u001a\u00020\u00192\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010XJ%\u0010¥\u0001\u001a\u00020\u00192\u0006\u0010+\u001a\u00020,2\f\u0010g\u001a\b\u0012\u0004\u0012\u0002090\u001bH\u0096@¢\u0006\u0002\u0010iJ\u001f\u0010¦\u0001\u001a\u00020\u00192\u0006\u0010+\u001a\u00020,2\u0006\u0010V\u001a\u000209H\u0096@¢\u0006\u0002\u0010SJ\u000f\u0010§\u0001\u001a\u00020\u0019H\u0096@¢\u0006\u0002\u00104J\u000f\u0010¨\u0001\u001a\u00020\u0019H\u0096@¢\u0006\u0002\u00104J\u000f\u0010©\u0001\u001a\u00020\u0019H\u0096@¢\u0006\u0002\u00104J\u000f\u0010ª\u0001\u001a\u00020\u0019H\u0096@¢\u0006\u0002\u00104J%\u0010«\u0001\u001a\u00020\u00192\b\u0010¬\u0001\u001a\u00030\u00ad\u00012\u0010\u0010®\u0001\u001a\u000b\u0012\u0006\u0012\u0004\u0018\u00010\b0¯\u0001H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\b0\u0013X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006±\u0001"}, d2 = {"Lcom/gunes/tv/VodDao_Impl;", "Lcom/gunes/tv/VodDao;", "__db", "Landroidx/room/RoomDatabase;", "<init>", "(Landroidx/room/RoomDatabase;)V", "__insertAdapterOfVodSource", "Landroidx/room/EntityInsertAdapter;", "Lcom/gunes/tv/VodSource;", "__converters", "Lcom/gunes/tv/Converters;", "__insertAdapterOfVodSource_1", "__insertAdapterOfVodItem", "Lcom/gunes/tv/VodItem;", "__insertAdapterOfPlaybackState", "Lcom/gunes/tv/PlaybackState;", "__insertAdapterOfWatchlistItem", "Lcom/gunes/tv/WatchlistItem;", "__updateAdapterOfVodSource", "Landroidx/room/EntityDeleteOrUpdateAdapter;", "insertVodSource", "", "source", "(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertVodSources", "", "sources", "", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertAllItems", FirebaseAnalytics.Param.ITEMS, "insertAllItemsSync", "updatePlaybackState", RemoteConfigConstants.ResponseFieldKey.STATE, "(Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertPlaybackStates", "states", "insertWatchlistItem", "item", "(Lcom/gunes/tv/WatchlistItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertWatchlistItems", "updateVodSource", "deleteSourceAndItsContent", "sourceId", "", "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllSources", "Lkotlinx/coroutines/flow/Flow;", "getAllSourceCardSummaries", "Lcom/gunes/tv/VodSourceCardSummary;", "getSourceById", "getAllSourcesList", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsForSource", "Lcom/gunes/tv/VodListSummary;", "getSearchItemsForSource", "getDistinctCategories", "", "type", "platform", "getDistinctPlatforms", "getItemsByCategoryAsc", "categoryName", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsByCategoryDesc", "getItemsByCategoryDateDesc", "getItemsByCategoryDateAsc", "getItemsWithNoCategoryAsc", "(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsWithNoCategoryDesc", "getItemsWithNoCategoryDateDesc", "getItemsWithNoCategoryDateAsc", "getItemsByCategoryAscFlow", "getItemsByCategoryDescFlow", "getItemsByCategoryDateDescFlow", "getItemsByCategoryDateAscFlow", "getItemsWithNoCategoryAscFlow", "getItemsWithNoCategoryDescFlow", "getItemsWithNoCategoryDateDescFlow", "getItemsWithNoCategoryDateAscFlow", "searchVodItems", SearchIntents.EXTRA_QUERY, "searchVodByName", "(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getVodItemWithSource", "Lcom/gunes/tv/VodItemWithSource;", "streamId", "getPlaybackState", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getPlaybackStateByStreamIdRange", "low", "high", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getPlaybackStateByStreamIdFamily", "getAllPlaybackStates", "getRecentValidPlaybackStates", "limit", "getPlaybackStatesByPrefix", "prefix", "getVodItemByStreamId", "getVodItemByStreamIdRange", "getVodItemBySourceAndStreamIdRange", "getVodItemsByStreamIds", "streamIds", "getVodItemsBySourceAndStreamIds", "(ILjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getVodItemByStreamIdFamily", "getVodItemByStreamIdFamilyAnySource", "getVodItemByStreamIdPrefix", "(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getVodItemByStreamIdPrefixAnySource", "getVodItemsByInternalId", "internalId", "(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllStreamIdsForSource", "getItemsByCategoryPreviewAsc", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsByCategoryPreviewDesc", "getItemsByCategoryPreviewDateDesc", "getItemsByCategoryPreviewDateAsc", "getItemsWithNoCategoryPreviewAsc", "(ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsWithNoCategoryPreviewDesc", "getItemsWithNoCategoryPreviewDateDesc", "getItemsWithNoCategoryPreviewDateAsc", "searchVodByTokensFast", "term1", "altTerm1", "trTerm1", "trTitleTerm1", "term2", "altTerm2", "trTerm2", "trTitleTerm2", "term3", "altTerm3", "trTerm3", "trTitleTerm3", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "searchVodFuzzyCandidates", "p1", "p2", "p3", "p4", "p5", "p6", "p7", "p8", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemCountForSource", "getTypeCountsForSource", "Lcom/gunes/tv/VodTypeCounts;", "getMaxAddedTimestampForSource", "getAllWatchlistItems", "getRecentWatchlistItems", "getWatchlistItemBySourceAndStreamId", "getWatchlistItemBySourceAndStreamIdRange", "getWatchlistItemByStreamIdFamily", "isInWatchlist", "getVodItemBySourceAndStreamId", "getVodItemsBySourceNameAndType", "name", "deleteSourceById", "deleteItemsBySourceId", "deletePlaybackState", "deleteItemsByStreamIds", "removeWatchlistItem", "clearAllVodItems", "clearAllVodSources", "clearAllPlaybackStates", "clearAllWatchlistItems", "__fetchRelationshipvodSourcesAscomGunesTvVodSource", "_connection", "Landroidx/sqlite/SQLiteConnection;", "_map", "Landroidx/collection/LongSparseArray;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodDao_Impl implements VodDao {
    private final Converters __converters;
    private final RoomDatabase __db;
    private final EntityInsertAdapter<PlaybackState> __insertAdapterOfPlaybackState;
    private final EntityInsertAdapter<VodItem> __insertAdapterOfVodItem;
    private final EntityInsertAdapter<VodSource> __insertAdapterOfVodSource;
    private final EntityInsertAdapter<VodSource> __insertAdapterOfVodSource_1;
    private final EntityInsertAdapter<WatchlistItem> __insertAdapterOfWatchlistItem;
    private final EntityDeleteOrUpdateAdapter<VodSource> __updateAdapterOfVodSource;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public VodDao_Impl(RoomDatabase __db) {
        Intrinsics.checkNotNullParameter(__db, "__db");
        this.__converters = new Converters();
        this.__db = __db;
        this.__insertAdapterOfVodSource = new EntityInsertAdapter<VodSource>() { // from class: com.gunes.tv.VodDao_Impl.1
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR ABORT INTO `vod_sources` (`id`,`name`,`source_type`,`serverUrl`,`userAgent`,`referer`,`origin`,`username`,`password`,`mac_address`,`cookie`,`poster_url`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, VodSource entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10177bindText(2, entity.getName());
                String strFromSourceType = VodDao_Impl.this.__converters.fromSourceType(entity.getSourceType());
                if (strFromSourceType == null) {
                    statement.mo10176bindNull(3);
                } else {
                    statement.mo10177bindText(3, strFromSourceType);
                }
                statement.mo10177bindText(4, entity.getServerUrl());
                String userAgent = entity.getUserAgent();
                if (userAgent == null) {
                    statement.mo10176bindNull(5);
                } else {
                    statement.mo10177bindText(5, userAgent);
                }
                String referer = entity.getReferer();
                if (referer == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, referer);
                }
                String origin = entity.getOrigin();
                if (origin == null) {
                    statement.mo10176bindNull(7);
                } else {
                    statement.mo10177bindText(7, origin);
                }
                String username = entity.getUsername();
                if (username == null) {
                    statement.mo10176bindNull(8);
                } else {
                    statement.mo10177bindText(8, username);
                }
                String password = entity.getPassword();
                if (password == null) {
                    statement.mo10176bindNull(9);
                } else {
                    statement.mo10177bindText(9, password);
                }
                String macAddress = entity.getMacAddress();
                if (macAddress == null) {
                    statement.mo10176bindNull(10);
                } else {
                    statement.mo10177bindText(10, macAddress);
                }
                String cookie = entity.getCookie();
                if (cookie == null) {
                    statement.mo10176bindNull(11);
                } else {
                    statement.mo10177bindText(11, cookie);
                }
                String posterUrl = entity.getPosterUrl();
                if (posterUrl == null) {
                    statement.mo10176bindNull(12);
                } else {
                    statement.mo10177bindText(12, posterUrl);
                }
            }
        };
        this.__insertAdapterOfVodSource_1 = new EntityInsertAdapter<VodSource>() { // from class: com.gunes.tv.VodDao_Impl.2
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `vod_sources` (`id`,`name`,`source_type`,`serverUrl`,`userAgent`,`referer`,`origin`,`username`,`password`,`mac_address`,`cookie`,`poster_url`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, VodSource entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10177bindText(2, entity.getName());
                String strFromSourceType = VodDao_Impl.this.__converters.fromSourceType(entity.getSourceType());
                if (strFromSourceType == null) {
                    statement.mo10176bindNull(3);
                } else {
                    statement.mo10177bindText(3, strFromSourceType);
                }
                statement.mo10177bindText(4, entity.getServerUrl());
                String userAgent = entity.getUserAgent();
                if (userAgent == null) {
                    statement.mo10176bindNull(5);
                } else {
                    statement.mo10177bindText(5, userAgent);
                }
                String referer = entity.getReferer();
                if (referer == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, referer);
                }
                String origin = entity.getOrigin();
                if (origin == null) {
                    statement.mo10176bindNull(7);
                } else {
                    statement.mo10177bindText(7, origin);
                }
                String username = entity.getUsername();
                if (username == null) {
                    statement.mo10176bindNull(8);
                } else {
                    statement.mo10177bindText(8, username);
                }
                String password = entity.getPassword();
                if (password == null) {
                    statement.mo10176bindNull(9);
                } else {
                    statement.mo10177bindText(9, password);
                }
                String macAddress = entity.getMacAddress();
                if (macAddress == null) {
                    statement.mo10176bindNull(10);
                } else {
                    statement.mo10177bindText(10, macAddress);
                }
                String cookie = entity.getCookie();
                if (cookie == null) {
                    statement.mo10176bindNull(11);
                } else {
                    statement.mo10177bindText(11, cookie);
                }
                String posterUrl = entity.getPosterUrl();
                if (posterUrl == null) {
                    statement.mo10176bindNull(12);
                } else {
                    statement.mo10177bindText(12, posterUrl);
                }
            }
        };
        this.__insertAdapterOfVodItem = new EntityInsertAdapter<VodItem>() { // from class: com.gunes.tv.VodDao_Impl.3
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `vod_items` (`id`,`source_id`,`stream_id`,`stream_id_internal`,`name`,`poster_url`,`type`,`category`,`plot`,`playback_url`,`container_extension`,`added_timestamp`,`year`,`imdb`,`platform`,`trailer`,`cover_image_url`,`imdb_id`,`search_normalized_name`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, VodItem entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10175bindLong(2, entity.getSourceId());
                statement.mo10177bindText(3, entity.getStreamId());
                statement.mo10175bindLong(4, entity.getStreamIdInternal());
                statement.mo10177bindText(5, entity.getName());
                String posterUrl = entity.getPosterUrl();
                if (posterUrl == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, posterUrl);
                }
                statement.mo10177bindText(7, entity.getType());
                String category = entity.getCategory();
                if (category == null) {
                    statement.mo10176bindNull(8);
                } else {
                    statement.mo10177bindText(8, category);
                }
                String plot = entity.getPlot();
                if (plot == null) {
                    statement.mo10176bindNull(9);
                } else {
                    statement.mo10177bindText(9, plot);
                }
                String playbackUrl = entity.getPlaybackUrl();
                if (playbackUrl == null) {
                    statement.mo10176bindNull(10);
                } else {
                    statement.mo10177bindText(10, playbackUrl);
                }
                String containerExtension = entity.getContainerExtension();
                if (containerExtension == null) {
                    statement.mo10176bindNull(11);
                } else {
                    statement.mo10177bindText(11, containerExtension);
                }
                statement.mo10175bindLong(12, entity.getAddedTimestamp());
                String year = entity.getYear();
                if (year == null) {
                    statement.mo10176bindNull(13);
                } else {
                    statement.mo10177bindText(13, year);
                }
                String imdb = entity.getImdb();
                if (imdb == null) {
                    statement.mo10176bindNull(14);
                } else {
                    statement.mo10177bindText(14, imdb);
                }
                String platform = entity.getPlatform();
                if (platform == null) {
                    statement.mo10176bindNull(15);
                } else {
                    statement.mo10177bindText(15, platform);
                }
                String trailer = entity.getTrailer();
                if (trailer == null) {
                    statement.mo10176bindNull(16);
                } else {
                    statement.mo10177bindText(16, trailer);
                }
                String coverImageUrl = entity.getCoverImageUrl();
                if (coverImageUrl == null) {
                    statement.mo10176bindNull(17);
                } else {
                    statement.mo10177bindText(17, coverImageUrl);
                }
                String imdbId = entity.getImdbId();
                if (imdbId == null) {
                    statement.mo10176bindNull(18);
                } else {
                    statement.mo10177bindText(18, imdbId);
                }
                String searchNormalizedName = entity.getSearchNormalizedName();
                if (searchNormalizedName == null) {
                    statement.mo10176bindNull(19);
                } else {
                    statement.mo10177bindText(19, searchNormalizedName);
                }
            }
        };
        this.__insertAdapterOfPlaybackState = new EntityInsertAdapter<PlaybackState>() { // from class: com.gunes.tv.VodDao_Impl.4
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `playback_state` (`stream_id`,`last_position_ms`,`duration_ms`,`episode_number`,`episode_title`,`last_updated`) VALUES (?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, PlaybackState entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10177bindText(1, entity.getStreamId());
                statement.mo10175bindLong(2, entity.getLastPositionMs());
                statement.mo10175bindLong(3, entity.getDurationMs());
                Integer episodeNumber = entity.getEpisodeNumber();
                if (episodeNumber == null) {
                    statement.mo10176bindNull(4);
                } else {
                    statement.mo10175bindLong(4, episodeNumber.intValue());
                }
                String episodeTitle = entity.getEpisodeTitle();
                if (episodeTitle == null) {
                    statement.mo10176bindNull(5);
                } else {
                    statement.mo10177bindText(5, episodeTitle);
                }
                statement.mo10175bindLong(6, entity.getLastUpdated());
            }
        };
        this.__insertAdapterOfWatchlistItem = new EntityInsertAdapter<WatchlistItem>() { // from class: com.gunes.tv.VodDao_Impl.5
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `watchlist_items` (`id`,`source_id`,`stream_id`,`name`,`poster_url`,`type`,`added_timestamp`) VALUES (nullif(?, 0),?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, WatchlistItem entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10175bindLong(2, entity.getSourceId());
                statement.mo10177bindText(3, entity.getStreamId());
                statement.mo10177bindText(4, entity.getName());
                String posterUrl = entity.getPosterUrl();
                if (posterUrl == null) {
                    statement.mo10176bindNull(5);
                } else {
                    statement.mo10177bindText(5, posterUrl);
                }
                statement.mo10177bindText(6, entity.getType());
                statement.mo10175bindLong(7, entity.getAddedTimestamp());
            }
        };
        this.__updateAdapterOfVodSource = new EntityDeleteOrUpdateAdapter<VodSource>() { // from class: com.gunes.tv.VodDao_Impl.6
            @Override // androidx.room.EntityDeleteOrUpdateAdapter
            protected String createQuery() {
                return "UPDATE OR ABORT `vod_sources` SET `id` = ?,`name` = ?,`source_type` = ?,`serverUrl` = ?,`userAgent` = ?,`referer` = ?,`origin` = ?,`username` = ?,`password` = ?,`mac_address` = ?,`cookie` = ?,`poster_url` = ? WHERE `id` = ?";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityDeleteOrUpdateAdapter
            public void bind(SQLiteStatement statement, VodSource entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10177bindText(2, entity.getName());
                String strFromSourceType = VodDao_Impl.this.__converters.fromSourceType(entity.getSourceType());
                if (strFromSourceType == null) {
                    statement.mo10176bindNull(3);
                } else {
                    statement.mo10177bindText(3, strFromSourceType);
                }
                statement.mo10177bindText(4, entity.getServerUrl());
                String userAgent = entity.getUserAgent();
                if (userAgent == null) {
                    statement.mo10176bindNull(5);
                } else {
                    statement.mo10177bindText(5, userAgent);
                }
                String referer = entity.getReferer();
                if (referer == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, referer);
                }
                String origin = entity.getOrigin();
                if (origin == null) {
                    statement.mo10176bindNull(7);
                } else {
                    statement.mo10177bindText(7, origin);
                }
                String username = entity.getUsername();
                if (username == null) {
                    statement.mo10176bindNull(8);
                } else {
                    statement.mo10177bindText(8, username);
                }
                String password = entity.getPassword();
                if (password == null) {
                    statement.mo10176bindNull(9);
                } else {
                    statement.mo10177bindText(9, password);
                }
                String macAddress = entity.getMacAddress();
                if (macAddress == null) {
                    statement.mo10176bindNull(10);
                } else {
                    statement.mo10177bindText(10, macAddress);
                }
                String cookie = entity.getCookie();
                if (cookie == null) {
                    statement.mo10176bindNull(11);
                } else {
                    statement.mo10177bindText(11, cookie);
                }
                String posterUrl = entity.getPosterUrl();
                if (posterUrl == null) {
                    statement.mo10176bindNull(12);
                } else {
                    statement.mo10177bindText(12, posterUrl);
                }
                statement.mo10175bindLong(13, entity.getId());
            }
        };
    }

    @Override // com.gunes.tv.VodDao
    public Object insertVodSource(final VodSource vodSource, Continuation<? super Long> continuation) {
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda62
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Long.valueOf(VodDao_Impl.insertVodSource$lambda$0(this.f$0, vodSource, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final long insertVodSource$lambda$0(VodDao_Impl vodDao_Impl, VodSource vodSource, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        return vodDao_Impl.__insertAdapterOfVodSource.insertAndReturnId(_connection, vodSource);
    }

    @Override // com.gunes.tv.VodDao
    public Object insertVodSources(final List<VodSource> list, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda42
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.insertVodSources$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertVodSources$lambda$0(VodDao_Impl vodDao_Impl, List list, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfVodSource_1.insert(_connection, list);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Object insertAllItems(final List<VodItem> list, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.insertAllItems$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertAllItems$lambda$0(VodDao_Impl vodDao_Impl, List list, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfVodItem.insert(_connection, list);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public void insertAllItemsSync(final List<VodItem> items) {
        Intrinsics.checkNotNullParameter(items, "items");
        DBUtil.performBlocking(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.insertAllItemsSync$lambda$0(this.f$0, items, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertAllItemsSync$lambda$0(VodDao_Impl vodDao_Impl, List list, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfVodItem.insert(_connection, list);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Object updatePlaybackState(final PlaybackState playbackState, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda70
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.updatePlaybackState$lambda$0(this.f$0, playbackState, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit updatePlaybackState$lambda$0(VodDao_Impl vodDao_Impl, PlaybackState playbackState, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfPlaybackState.insert(_connection, playbackState);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Object insertPlaybackStates(final List<PlaybackState> list, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda71
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.insertPlaybackStates$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertPlaybackStates$lambda$0(VodDao_Impl vodDao_Impl, List list, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfPlaybackState.insert(_connection, list);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Object insertWatchlistItem(final WatchlistItem watchlistItem, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda46
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.insertWatchlistItem$lambda$0(this.f$0, watchlistItem, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertWatchlistItem$lambda$0(VodDao_Impl vodDao_Impl, WatchlistItem watchlistItem, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfWatchlistItem.insert(_connection, watchlistItem);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Object insertWatchlistItems(final List<WatchlistItem> list, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.insertWatchlistItems$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertWatchlistItems$lambda$0(VodDao_Impl vodDao_Impl, List list, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__insertAdapterOfWatchlistItem.insert(_connection, list);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Object updateVodSource(final VodSource vodSource, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.updateVodSource$lambda$0(this.f$0, vodSource, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit updateVodSource$lambda$0(VodDao_Impl vodDao_Impl, VodSource vodSource, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        vodDao_Impl.__updateAdapterOfVodSource.handle(_connection, vodSource);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDao_Impl$deleteSourceAndItsContent$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDao_Impl.kt */
    @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDao_Impl$deleteSourceAndItsContent$2", f = "VodDao_Impl.kt", i = {}, l = {407}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06942 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
        final /* synthetic */ int $sourceId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06942(int i, Continuation<? super C06942> continuation) {
            super(1, continuation);
            this.$sourceId = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Continuation<?> continuation) {
            return VodDao_Impl.this.new C06942(this.$sourceId, continuation);
        }

        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Continuation<? super Unit> continuation) {
            return ((C06942) create(continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (VodDao_Impl.super.deleteSourceAndItsContent(this.$sourceId, this) == coroutine_suspended) {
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
    }

    @Override // com.gunes.tv.VodDao
    public Object deleteSourceAndItsContent(int i, Continuation<? super Unit> continuation) {
        Object objPerformInTransactionSuspending = DBUtil.performInTransactionSuspending(this.__db, new C06942(i, null), continuation);
        return objPerformInTransactionSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformInTransactionSuspending : Unit.INSTANCE;
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodSource>> getAllSources() {
        final String str = "SELECT * FROM vod_sources ORDER BY name ASC";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_sources"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda36
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getAllSources$lambda$0(str, this, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllSources$lambda$0(String str, VodDao_Impl vodDao_Impl, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_type");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "serverUrl");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "userAgent");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "referer");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "origin");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_USERNAME);
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_PASSWORD);
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "mac_address");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cookie");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                String text = sQLiteStatementPrepare.getText(columnIndexOrThrow2);
                int i2 = columnIndexOrThrow;
                int i3 = columnIndexOrThrow2;
                VodSource.SourceType sourceType = vodDao_Impl.__converters.toSourceType(sQLiteStatementPrepare.isNull(columnIndexOrThrow3) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow3));
                if (sourceType == null) {
                    throw new IllegalStateException("Expected NON-NULL 'com.gunes.tv.VodSource.SourceType', but it was NULL.".toString());
                }
                arrayList.add(new VodSource(i, text, sourceType, sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.isNull(columnIndexOrThrow7) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.isNull(columnIndexOrThrow12) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow12)));
                columnIndexOrThrow = i2;
                columnIndexOrThrow2 = i3;
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodSourceCardSummary>> getAllSourceCardSummaries() {
        final String str = "\n        SELECT s.*,\n               COALESCE(SUM(CASE WHEN i.type = 'movie' THEN 1 ELSE 0 END), 0) AS movie_count,\n               COALESCE(SUM(CASE WHEN i.type = 'series' THEN 1 ELSE 0 END), 0) AS series_count\n        FROM vod_sources s\n        LEFT JOIN vod_items i ON i.source_id = s.id\n        GROUP BY s.id\n        ORDER BY s.name ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_sources", "vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda73
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getAllSourceCardSummaries$lambda$0(str, this, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllSourceCardSummaries$lambda$0(String str, VodDao_Impl vodDao_Impl, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_type");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "serverUrl");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "userAgent");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "referer");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "origin");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_USERNAME);
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_PASSWORD);
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "mac_address");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cookie");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "movie_count");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "series_count");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i = columnIndexOrThrow11;
                int i2 = columnIndexOrThrow12;
                int i3 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow13);
                int i4 = columnIndexOrThrow13;
                int i5 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow14);
                int i6 = columnIndexOrThrow14;
                int i7 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                String text = sQLiteStatementPrepare.getText(columnIndexOrThrow2);
                int i8 = columnIndexOrThrow;
                int i9 = columnIndexOrThrow2;
                VodSource.SourceType sourceType = vodDao_Impl.__converters.toSourceType(sQLiteStatementPrepare.isNull(columnIndexOrThrow3) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow3));
                if (sourceType == null) {
                    throw new IllegalStateException("Expected NON-NULL 'com.gunes.tv.VodSource.SourceType', but it was NULL.".toString());
                }
                arrayList.add(new VodSourceCardSummary(new VodSource(i7, text, sourceType, sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.isNull(columnIndexOrThrow7) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(i) ? null : sQLiteStatementPrepare.getText(i), sQLiteStatementPrepare.isNull(i2) ? null : sQLiteStatementPrepare.getText(i2)), i3, i5));
                columnIndexOrThrow11 = i;
                columnIndexOrThrow12 = i2;
                columnIndexOrThrow13 = i4;
                columnIndexOrThrow14 = i6;
                columnIndexOrThrow = i8;
                columnIndexOrThrow2 = i9;
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getSourceById(final int i, Continuation<? super VodSource> continuation) {
        final String str = "SELECT * FROM vod_sources WHERE id = ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda43
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getSourceById$lambda$0(str, i, this, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodSource getSourceById$lambda$0(String str, int i, VodDao_Impl vodDao_Impl, SQLiteConnection _connection) {
        VodSource vodSource;
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_type");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "serverUrl");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "userAgent");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "referer");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "origin");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_USERNAME);
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_PASSWORD);
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "mac_address");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cookie");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            if (sQLiteStatementPrepare.step()) {
                int i2 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                String text = sQLiteStatementPrepare.getText(columnIndexOrThrow2);
                VodSource.SourceType sourceType = vodDao_Impl.__converters.toSourceType(sQLiteStatementPrepare.isNull(columnIndexOrThrow3) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow3));
                if (sourceType == null) {
                    throw new IllegalStateException("Expected NON-NULL 'com.gunes.tv.VodSource.SourceType', but it was NULL.".toString());
                }
                vodSource = new VodSource(i2, text, sourceType, sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.isNull(columnIndexOrThrow7) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.isNull(columnIndexOrThrow12) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow12));
            } else {
                vodSource = null;
            }
            sQLiteStatementPrepare.close();
            return vodSource;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getAllSourcesList(Continuation<? super List<VodSource>> continuation) {
        final String str = "SELECT * FROM vod_sources ORDER BY id ASC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda53
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getAllSourcesList$lambda$0(str, this, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllSourcesList$lambda$0(String str, VodDao_Impl vodDao_Impl, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_type");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "serverUrl");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "userAgent");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "referer");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "origin");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_USERNAME);
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, HintConstants.AUTOFILL_HINT_PASSWORD);
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "mac_address");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cookie");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                String text = sQLiteStatementPrepare.getText(columnIndexOrThrow2);
                int i2 = columnIndexOrThrow;
                int i3 = columnIndexOrThrow2;
                VodSource.SourceType sourceType = vodDao_Impl.__converters.toSourceType(sQLiteStatementPrepare.isNull(columnIndexOrThrow3) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow3));
                if (sourceType == null) {
                    throw new IllegalStateException("Expected NON-NULL 'com.gunes.tv.VodSource.SourceType', but it was NULL.".toString());
                }
                arrayList.add(new VodSource(i, text, sourceType, sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.isNull(columnIndexOrThrow7) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.isNull(columnIndexOrThrow12) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow12)));
                columnIndexOrThrow = i2;
                columnIndexOrThrow2 = i3;
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsForSource(final int sourceId) {
        final String str = "SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id FROM vod_items WHERE source_id = ? ORDER BY name ASC";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda79
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsForSource$lambda$0(str, sourceId, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsForSource$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getSearchItemsForSource(final int i, Continuation<? super List<VodListSummary>> continuation) {
        final String str = "SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id FROM vod_items WHERE source_id = ? ORDER BY name ASC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda48
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getSearchItemsForSource$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getSearchItemsForSource$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<String>> getDistinctCategories(final int sourceId, final String type, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        final String str = "\n        SELECT DISTINCT category\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n        ORDER BY category ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda59
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getDistinctCategories$lambda$0(str, sourceId, type, platform, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getDistinctCategories$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(sQLiteStatementPrepare.isNull(0) ? null : sQLiteStatementPrepare.getText(0));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<String>> getDistinctPlatforms(final int sourceId, final String type) {
        Intrinsics.checkNotNullParameter(type, "type");
        final String str = "\n        SELECT DISTINCT platform\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND platform IS NOT NULL\n          AND TRIM(platform) != ''\n        ORDER BY platform ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda24
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getDistinctPlatforms$lambda$0(str, sourceId, type, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getDistinctPlatforms$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(sQLiteStatementPrepare.isNull(0) ? null : sQLiteStatementPrepare.getText(0));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryAsc(final int i, final String str, final String str2, final String str3, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY name ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda38
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryAsc$lambda$0(str4, i, str, str3, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryAsc$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryDesc(final int i, final String str, final String str2, final String str3, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY name DESC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda63
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryDesc$lambda$0(str4, i, str, str3, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryDesc$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryDateDesc(final int i, final String str, final String str2, final String str3, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY added_timestamp DESC, id DESC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda26
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryDateDesc$lambda$0(str4, i, str, str3, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryDateDesc$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryDateAsc(final int i, final String str, final String str2, final String str3, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY added_timestamp ASC, id ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda81
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryDateAsc$lambda$0(str4, i, str, str3, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryDateAsc$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryAsc(final int i, final String str, final String str2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY name ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryAsc$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryAsc$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryDesc(final int i, final String str, final String str2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY name DESC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda83
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryDesc$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryDesc$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryDateDesc(final int i, final String str, final String str2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY added_timestamp DESC, id DESC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda51
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryDateDesc$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryDateDesc$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryDateAsc(final int i, final String str, final String str2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY added_timestamp ASC, id ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryDateAsc$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryDateAsc$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsByCategoryAscFlow(final int sourceId, final String type, final String categoryName, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY name ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda76
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryAscFlow$lambda$0(str, sourceId, type, platform, categoryName, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryAscFlow$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsByCategoryDescFlow(final int sourceId, final String type, final String categoryName, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY name DESC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda29
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryDescFlow$lambda$0(str, sourceId, type, platform, categoryName, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryDescFlow$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsByCategoryDateDescFlow(final int sourceId, final String type, final String categoryName, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY added_timestamp DESC, id DESC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda82
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryDateDescFlow$lambda$0(str, sourceId, type, platform, categoryName, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryDateDescFlow$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsByCategoryDateAscFlow(final int sourceId, final String type, final String categoryName, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY added_timestamp ASC, id ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda40
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryDateAscFlow$lambda$0(str, sourceId, type, platform, categoryName, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryDateAscFlow$lambda$0(String str, int i, String str2, String str3, String str4, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsWithNoCategoryAscFlow(final int sourceId, final String type, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY name ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryAscFlow$lambda$0(str, sourceId, type, platform, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryAscFlow$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsWithNoCategoryDescFlow(final int sourceId, final String type, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY name DESC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryDescFlow$lambda$0(str, sourceId, type, platform, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryDescFlow$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsWithNoCategoryDateDescFlow(final int sourceId, final String type, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY added_timestamp DESC, id DESC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda37
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryDateDescFlow$lambda$0(str, sourceId, type, platform, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryDateDescFlow$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<List<VodListSummary>> getItemsWithNoCategoryDateAscFlow(final int sourceId, final String type, final String platform) {
        Intrinsics.checkNotNullParameter(type, "type");
        final String str = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY added_timestamp ASC, id ASC\n        ";
        return FlowUtil.createFlow(this.__db, false, new String[]{"vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryDateAscFlow$lambda$0(str, sourceId, type, platform, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryDateAscFlow$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object searchVodItems(final int i, final String str, final String str2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb FROM vod_items WHERE source_id = ? AND type = ? AND name LIKE '%' || ? || '%' ORDER BY name ASC LIMIT 100";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda47
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.searchVodItems$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List searchVodItems$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str3);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), null));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object searchVodByName(final int i, final String str, Continuation<? super List<VodListSummary>> continuation) {
        final String str2 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension \n        FROM vod_items \n        WHERE source_id = ? \n        AND \n        REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(\n            LOWER(name), \n            'ö', 'o'), \n            'ü', 'u'), \n            'ş', 's'), \n            'ı', 'i'), \n            'ğ', 'g'), \n            'ç', 'c') \n        LIKE ? \n        ORDER BY name ASC \n        LIMIT 100\n    ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.searchVodByName$lambda$0(str2, i, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List searchVodByName$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), null, null, null));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Flow<VodItemWithSource> getVodItemWithSource(final String streamId, final int sourceId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        final String str = "SELECT * FROM vod_items WHERE stream_id = ? AND source_id = ?";
        return FlowUtil.createFlow(this.__db, true, new String[]{"vod_sources", "vod_items"}, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda30
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemWithSource$lambda$0(str, streamId, sourceId, this, (SQLiteConnection) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItemWithSource getVodItemWithSource$lambda$0(String str, String str2, int i, VodDao_Impl vodDao_Impl, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10175bindLong(2, i);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItemWithSource vodItemWithSource = null;
            LongSparseArray<VodSource> longSparseArray = new LongSparseArray<>(0, 1, null);
            while (sQLiteStatementPrepare.step()) {
                longSparseArray.put(sQLiteStatementPrepare.getLong(columnIndexOrThrow2), null);
                columnIndexOrThrow10 = columnIndexOrThrow10;
            }
            int i2 = columnIndexOrThrow10;
            sQLiteStatementPrepare.reset();
            vodDao_Impl.__fetchRelationshipvodSourcesAscomGunesTvVodSource(_connection, longSparseArray);
            if (sQLiteStatementPrepare.step()) {
                VodItem vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(i2) ? null : sQLiteStatementPrepare.getText(i2), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
                VodSource vodSource = longSparseArray.get(sQLiteStatementPrepare.getLong(columnIndexOrThrow2));
                if (vodSource == null) {
                    throw new IllegalStateException("Relationship item 'source' was expected to be NON-NULL but is NULL in @Relation involving a parent column named 'source_id' and entityColumn named 'id'.".toString());
                }
                vodItemWithSource = new VodItemWithSource(vodItem, vodSource);
            }
            sQLiteStatementPrepare.close();
            return vodItemWithSource;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getPlaybackState(final String str, Continuation<? super PlaybackState> continuation) {
        final String str2 = "SELECT * FROM playback_state WHERE stream_id = ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda57
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getPlaybackState$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlaybackState getPlaybackState$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_position_ms");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "duration_ms");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_updated");
            PlaybackState playbackState = null;
            if (sQLiteStatementPrepare.step()) {
                playbackState = new PlaybackState(sQLiteStatementPrepare.getText(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getLong(columnIndexOrThrow3), sQLiteStatementPrepare.isNull(columnIndexOrThrow4) ? null : Integer.valueOf((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4)), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getLong(columnIndexOrThrow6));
            }
            return playbackState;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getPlaybackStateByStreamIdRange(final String str, final String str2, Continuation<? super PlaybackState> continuation) {
        final String str3 = "\n        SELECT * FROM playback_state\n        WHERE stream_id >= ? AND stream_id <= ?\n        ORDER BY last_updated DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getPlaybackStateByStreamIdRange$lambda$0(str3, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlaybackState getPlaybackStateByStreamIdRange$lambda$0(String str, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10177bindText(2, str3);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_position_ms");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "duration_ms");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_updated");
            PlaybackState playbackState = null;
            if (sQLiteStatementPrepare.step()) {
                playbackState = new PlaybackState(sQLiteStatementPrepare.getText(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getLong(columnIndexOrThrow3), sQLiteStatementPrepare.isNull(columnIndexOrThrow4) ? null : Integer.valueOf((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4)), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getLong(columnIndexOrThrow6));
            }
            return playbackState;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getPlaybackStateByStreamIdFamily(final String str, Continuation<? super PlaybackState> continuation) {
        final String str2 = "\n        SELECT * FROM playback_state\n        WHERE stream_id = ?\n           OR stream_id GLOB ? || '|*'\n           OR stream_id GLOB ? || '_*'\n        ORDER BY CASE WHEN stream_id = ? THEN 0 ELSE 1 END, last_updated DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda44
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getPlaybackStateByStreamIdFamily$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlaybackState getPlaybackStateByStreamIdFamily$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str2);
            sQLiteStatementPrepare.mo10177bindText(4, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_position_ms");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "duration_ms");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_updated");
            PlaybackState playbackState = null;
            if (sQLiteStatementPrepare.step()) {
                playbackState = new PlaybackState(sQLiteStatementPrepare.getText(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getLong(columnIndexOrThrow3), sQLiteStatementPrepare.isNull(columnIndexOrThrow4) ? null : Integer.valueOf((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4)), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getLong(columnIndexOrThrow6));
            }
            return playbackState;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getAllPlaybackStates(Continuation<? super List<PlaybackState>> continuation) {
        final String str = "SELECT * FROM playback_state ORDER BY last_updated DESC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda80
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getAllPlaybackStates$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllPlaybackStates$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_position_ms");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "duration_ms");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_updated");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new PlaybackState(sQLiteStatementPrepare.getText(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getLong(columnIndexOrThrow3), sQLiteStatementPrepare.isNull(columnIndexOrThrow4) ? null : Integer.valueOf((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4)), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getLong(columnIndexOrThrow6)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getRecentValidPlaybackStates(final int i, Continuation<? super List<PlaybackState>> continuation) {
        final String str = "\n        SELECT * FROM playback_state\n        WHERE last_position_ms > 5000\n          AND duration_ms > 0\n        ORDER BY last_updated DESC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda74
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getRecentValidPlaybackStates$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getRecentValidPlaybackStates$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_position_ms");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "duration_ms");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_updated");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new PlaybackState(sQLiteStatementPrepare.getText(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getLong(columnIndexOrThrow3), sQLiteStatementPrepare.isNull(columnIndexOrThrow4) ? null : Integer.valueOf((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4)), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getLong(columnIndexOrThrow6)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getPlaybackStatesByPrefix(final String str, Continuation<? super List<PlaybackState>> continuation) {
        final String str2 = "SELECT * FROM playback_state WHERE stream_id LIKE ? || '%' ORDER BY last_updated DESC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda64
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getPlaybackStatesByPrefix$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getPlaybackStatesByPrefix$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_position_ms");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "duration_ms");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "last_updated");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new PlaybackState(sQLiteStatementPrepare.getText(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getLong(columnIndexOrThrow3), sQLiteStatementPrepare.isNull(columnIndexOrThrow4) ? null : Integer.valueOf((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4)), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getLong(columnIndexOrThrow6)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemByStreamId(final String str, Continuation<? super VodItem> continuation) {
        final String str2 = "SELECT * FROM vod_items WHERE stream_id = ? LIMIT 1";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda66
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemByStreamId$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemByStreamId$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemByStreamIdRange(final String str, final String str2, Continuation<? super VodItem> continuation) {
        final String str3 = "\n        SELECT * FROM vod_items\n        WHERE stream_id >= ? AND stream_id <= ?\n        ORDER BY id DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda61
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemByStreamIdRange$lambda$0(str3, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemByStreamIdRange$lambda$0(String str, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10177bindText(2, str3);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemBySourceAndStreamIdRange(final int i, final String str, final String str2, Continuation<? super VodItem> continuation) {
        final String str3 = "\n        SELECT * FROM vod_items\n        WHERE source_id = ? AND stream_id >= ? AND stream_id <= ?\n        ORDER BY id DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda34
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemBySourceAndStreamIdRange$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemBySourceAndStreamIdRange$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str3);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemsByStreamIds(final List<String> list, Continuation<? super List<VodItem>> continuation) {
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT * FROM vod_items WHERE stream_id IN (");
        StringUtil.appendPlaceholders(sb, list.size());
        sb.append(")");
        final String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda33
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemsByStreamIds$lambda$0(string, list, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getVodItemsByStreamIds$lambda$0(String str, List list, SQLiteConnection _connection) {
        int i;
        String text;
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            Iterator it = list.iterator();
            int i2 = 1;
            while (it.hasNext()) {
                sQLiteStatementPrepare.mo10177bindText(i2, (String) it.next());
                i2++;
            }
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i3 = columnIndexOrThrow14;
                ArrayList arrayList2 = arrayList;
                int i4 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                int i5 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2);
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow3);
                int i6 = columnIndexOrThrow2;
                int i7 = columnIndexOrThrow3;
                int i8 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4);
                String text3 = sQLiteStatementPrepare.getText(columnIndexOrThrow5);
                String text4 = sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6);
                String text5 = sQLiteStatementPrepare.getText(columnIndexOrThrow7);
                String text6 = sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8);
                String text7 = sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9);
                String text8 = sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10);
                String text9 = sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11);
                long j = sQLiteStatementPrepare.getLong(columnIndexOrThrow12);
                String text10 = sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13);
                if (sQLiteStatementPrepare.isNull(i3)) {
                    i = columnIndexOrThrow;
                    text = null;
                } else {
                    i = columnIndexOrThrow;
                    text = sQLiteStatementPrepare.getText(i3);
                }
                String text11 = sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15);
                int i9 = columnIndexOrThrow15;
                int i10 = columnIndexOrThrow16;
                String text12 = sQLiteStatementPrepare.isNull(i10) ? null : sQLiteStatementPrepare.getText(i10);
                columnIndexOrThrow16 = i10;
                int i11 = columnIndexOrThrow17;
                String text13 = sQLiteStatementPrepare.isNull(i11) ? null : sQLiteStatementPrepare.getText(i11);
                columnIndexOrThrow17 = i11;
                int i12 = columnIndexOrThrow18;
                String text14 = sQLiteStatementPrepare.isNull(i12) ? null : sQLiteStatementPrepare.getText(i12);
                columnIndexOrThrow18 = i12;
                int i13 = columnIndexOrThrow19;
                arrayList2.add(new VodItem(i4, i5, text2, i8, text3, text4, text5, text6, text7, text8, text9, j, text10, text, text11, text12, text13, text14, sQLiteStatementPrepare.isNull(i13) ? null : sQLiteStatementPrepare.getText(i13)));
                columnIndexOrThrow19 = i13;
                columnIndexOrThrow2 = i6;
                columnIndexOrThrow = i;
                arrayList = arrayList2;
                columnIndexOrThrow15 = i9;
                columnIndexOrThrow14 = i3;
                columnIndexOrThrow3 = i7;
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemsBySourceAndStreamIds(final int i, final List<String> list, Continuation<? super List<VodItem>> continuation) {
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT * FROM vod_items WHERE source_id = ? AND stream_id IN (");
        StringUtil.appendPlaceholders(sb, list.size());
        sb.append(")");
        final String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemsBySourceAndStreamIds$lambda$0(string, i, list, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getVodItemsBySourceAndStreamIds$lambda$0(String str, int i, List list, SQLiteConnection _connection) {
        int i2;
        String text;
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            Iterator it = list.iterator();
            int i3 = 2;
            while (it.hasNext()) {
                sQLiteStatementPrepare.mo10177bindText(i3, (String) it.next());
                i3++;
            }
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i4 = columnIndexOrThrow14;
                ArrayList arrayList2 = arrayList;
                int i5 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                int i6 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2);
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow3);
                int i7 = columnIndexOrThrow2;
                int i8 = columnIndexOrThrow3;
                int i9 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4);
                String text3 = sQLiteStatementPrepare.getText(columnIndexOrThrow5);
                String text4 = sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6);
                String text5 = sQLiteStatementPrepare.getText(columnIndexOrThrow7);
                String text6 = sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8);
                String text7 = sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9);
                String text8 = sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10);
                String text9 = sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11);
                long j = sQLiteStatementPrepare.getLong(columnIndexOrThrow12);
                String text10 = sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13);
                if (sQLiteStatementPrepare.isNull(i4)) {
                    i2 = columnIndexOrThrow;
                    text = null;
                } else {
                    i2 = columnIndexOrThrow;
                    text = sQLiteStatementPrepare.getText(i4);
                }
                String text11 = sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15);
                int i10 = columnIndexOrThrow15;
                int i11 = columnIndexOrThrow16;
                String text12 = sQLiteStatementPrepare.isNull(i11) ? null : sQLiteStatementPrepare.getText(i11);
                columnIndexOrThrow16 = i11;
                int i12 = columnIndexOrThrow17;
                String text13 = sQLiteStatementPrepare.isNull(i12) ? null : sQLiteStatementPrepare.getText(i12);
                columnIndexOrThrow17 = i12;
                int i13 = columnIndexOrThrow18;
                String text14 = sQLiteStatementPrepare.isNull(i13) ? null : sQLiteStatementPrepare.getText(i13);
                columnIndexOrThrow18 = i13;
                int i14 = columnIndexOrThrow19;
                arrayList2.add(new VodItem(i5, i6, text2, i9, text3, text4, text5, text6, text7, text8, text9, j, text10, text, text11, text12, text13, text14, sQLiteStatementPrepare.isNull(i14) ? null : sQLiteStatementPrepare.getText(i14)));
                columnIndexOrThrow19 = i14;
                columnIndexOrThrow2 = i7;
                columnIndexOrThrow = i2;
                arrayList = arrayList2;
                columnIndexOrThrow15 = i10;
                columnIndexOrThrow14 = i4;
                columnIndexOrThrow3 = i8;
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemByStreamIdFamily(final int i, final String str, Continuation<? super VodItem> continuation) {
        final String str2 = "\n        SELECT * FROM vod_items\n        WHERE source_id = ?\n          AND (\n              stream_id = ?\n              OR stream_id GLOB ? || '|*'\n              OR stream_id GLOB ? || '_*'\n          )\n        ORDER BY CASE WHEN stream_id = ? THEN 0 ELSE 1 END, id DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda56
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemByStreamIdFamily$lambda$0(str2, i, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemByStreamIdFamily$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str2);
            sQLiteStatementPrepare.mo10177bindText(4, str2);
            sQLiteStatementPrepare.mo10177bindText(5, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemByStreamIdFamilyAnySource(final String str, Continuation<? super VodItem> continuation) {
        final String str2 = "\n        SELECT * FROM vod_items\n        WHERE stream_id = ?\n           OR stream_id GLOB ? || '|*'\n           OR stream_id GLOB ? || '_*'\n        ORDER BY CASE WHEN stream_id = ? THEN 0 ELSE 1 END, id DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda69
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemByStreamIdFamilyAnySource$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemByStreamIdFamilyAnySource$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str2);
            sQLiteStatementPrepare.mo10177bindText(4, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemByStreamIdPrefix(final String str, final int i, Continuation<? super VodItem> continuation) {
        final String str2 = "SELECT * FROM vod_items WHERE stream_id LIKE ? || '%' AND source_id = ? LIMIT 1";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemByStreamIdPrefix$lambda$0(str2, str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemByStreamIdPrefix$lambda$0(String str, String str2, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10175bindLong(2, i);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemByStreamIdPrefixAnySource(final String str, Continuation<? super VodItem> continuation) {
        final String str2 = "SELECT * FROM vod_items WHERE stream_id LIKE ? || '%' LIMIT 1";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemByStreamIdPrefixAnySource$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemByStreamIdPrefixAnySource$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemsByInternalId(final int i, final int i2, Continuation<? super List<VodItem>> continuation) {
        final String str = "SELECT * FROM vod_items WHERE source_id = ? AND stream_id_internal = ? LIMIT 5";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemsByInternalId$lambda$0(str, i, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getVodItemsByInternalId$lambda$0(String str, int i, int i2, SQLiteConnection _connection) {
        int i3;
        String text;
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10175bindLong(2, i2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i4 = columnIndexOrThrow14;
                ArrayList arrayList2 = arrayList;
                int i5 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                int i6 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2);
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow3);
                int i7 = columnIndexOrThrow2;
                int i8 = columnIndexOrThrow3;
                int i9 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4);
                String text3 = sQLiteStatementPrepare.getText(columnIndexOrThrow5);
                String text4 = sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6);
                String text5 = sQLiteStatementPrepare.getText(columnIndexOrThrow7);
                String text6 = sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8);
                String text7 = sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9);
                String text8 = sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10);
                String text9 = sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11);
                long j = sQLiteStatementPrepare.getLong(columnIndexOrThrow12);
                String text10 = sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13);
                if (sQLiteStatementPrepare.isNull(i4)) {
                    i3 = columnIndexOrThrow;
                    text = null;
                } else {
                    i3 = columnIndexOrThrow;
                    text = sQLiteStatementPrepare.getText(i4);
                }
                String text11 = sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15);
                int i10 = columnIndexOrThrow15;
                int i11 = columnIndexOrThrow16;
                String text12 = sQLiteStatementPrepare.isNull(i11) ? null : sQLiteStatementPrepare.getText(i11);
                columnIndexOrThrow16 = i11;
                int i12 = columnIndexOrThrow17;
                String text13 = sQLiteStatementPrepare.isNull(i12) ? null : sQLiteStatementPrepare.getText(i12);
                columnIndexOrThrow17 = i12;
                int i13 = columnIndexOrThrow18;
                String text14 = sQLiteStatementPrepare.isNull(i13) ? null : sQLiteStatementPrepare.getText(i13);
                columnIndexOrThrow18 = i13;
                int i14 = columnIndexOrThrow19;
                arrayList2.add(new VodItem(i5, i6, text2, i9, text3, text4, text5, text6, text7, text8, text9, j, text10, text, text11, text12, text13, text14, sQLiteStatementPrepare.isNull(i14) ? null : sQLiteStatementPrepare.getText(i14)));
                columnIndexOrThrow19 = i14;
                columnIndexOrThrow2 = i7;
                columnIndexOrThrow = i3;
                arrayList = arrayList2;
                columnIndexOrThrow15 = i10;
                columnIndexOrThrow14 = i4;
                columnIndexOrThrow3 = i8;
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getAllStreamIdsForSource(final int i, Continuation<? super List<String>> continuation) {
        final String str = "SELECT stream_id FROM vod_items WHERE source_id = ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda72
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getAllStreamIdsForSource$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllStreamIdsForSource$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(sQLiteStatementPrepare.getText(0));
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryPreviewAsc(final int i, final String str, final String str2, final String str3, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY name ASC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryPreviewAsc$lambda$0(str4, i, str, str3, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryPreviewAsc$lambda$0(String str, int i, String str2, String str3, String str4, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            sQLiteStatementPrepare.mo10175bindLong(7, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryPreviewDesc(final int i, final String str, final String str2, final String str3, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY name DESC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda77
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryPreviewDesc$lambda$0(str4, i, str, str3, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryPreviewDesc$lambda$0(String str, int i, String str2, String str3, String str4, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            sQLiteStatementPrepare.mo10175bindLong(7, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryPreviewDateDesc(final int i, final String str, final String str2, final String str3, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY added_timestamp DESC, id DESC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda28
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryPreviewDateDesc$lambda$0(str4, i, str, str3, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryPreviewDateDesc$lambda$0(String str, int i, String str2, String str3, String str4, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            sQLiteStatementPrepare.mo10175bindLong(7, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsByCategoryPreviewDateAsc(final int i, final String str, final String str2, final String str3, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str4 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (\n              category = ?\n              OR (',' || REPLACE(category, ', ', ',') || ',') LIKE '%,' || ? || ',%'\n          )\n        ORDER BY added_timestamp ASC, id ASC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda27
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsByCategoryPreviewDateAsc$lambda$0(str4, i, str, str3, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsByCategoryPreviewDateAsc$lambda$0(String str, int i, String str2, String str3, String str4, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10177bindText(5, str4);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            sQLiteStatementPrepare.mo10175bindLong(7, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryPreviewAsc(final int i, final String str, final String str2, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY name ASC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda45
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryPreviewAsc$lambda$0(str3, i, str, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryPreviewAsc$lambda$0(String str, int i, String str2, String str3, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10175bindLong(5, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryPreviewDesc(final int i, final String str, final String str2, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY name DESC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryPreviewDesc$lambda$0(str3, i, str, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryPreviewDesc$lambda$0(String str, int i, String str2, String str3, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10175bindLong(5, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryPreviewDateDesc(final int i, final String str, final String str2, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY added_timestamp DESC, id DESC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda54
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryPreviewDateDesc$lambda$0(str3, i, str, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryPreviewDateDesc$lambda$0(String str, int i, String str2, String str3, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10175bindLong(5, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemsWithNoCategoryPreviewDateAsc(final int i, final String str, final String str2, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str3 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE source_id = ?\n          AND type = ?\n          AND (? IS NULL OR platform = ?)\n          AND (category IS NULL OR TRIM(category) = '')\n        ORDER BY added_timestamp ASC, id ASC\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getItemsWithNoCategoryPreviewDateAsc$lambda$0(str3, i, str, str2, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsWithNoCategoryPreviewDateAsc$lambda$0(String str, int i, String str2, String str3, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str3);
            }
            sQLiteStatementPrepare.mo10175bindLong(5, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new VodListSummary((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object searchVodByTokensFast(final int i, final String str, final String str2, final String str3, final String str4, final String str5, final String str6, final String str7, final String str8, final String str9, final String str10, final String str11, final String str12, Continuation<? super List<VodListSummary>> continuation) {
        final String str13 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE (? = -1 OR source_id = ?)\n          AND (\n            (search_normalized_name IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n          )\n          AND (\n            ? IS NULL\n            OR (search_normalized_name IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n          )\n          AND (\n            ? IS NULL\n            OR (search_normalized_name IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n            OR name LIKE '%' || ? || '%'\n          )\n        ORDER BY\n          CASE\n            WHEN search_normalized_name IS NOT NULL AND search_normalized_name LIKE ? || '%' THEN 0\n            WHEN name LIKE ? || '%' OR name LIKE ? || '%' OR name LIKE ? || '%' THEN 1\n            WHEN search_normalized_name IS NOT NULL AND search_normalized_name LIKE '% ' || ? || '%' THEN 2\n            WHEN name LIKE '% ' || ? || '%' OR name LIKE '% ' || ? || '%' OR name LIKE '% ' || ? || '%' THEN 3\n            ELSE 4\n          END,\n          name ASC\n        LIMIT 100\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.searchVodByTokensFast$lambda$0(str13, i, str2, str, str3, str4, str5, str6, str7, str8, str9, str10, str11, str12, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List searchVodByTokensFast$lambda$0(String str, int i, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        long j = i;
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            sQLiteStatementPrepare.mo10175bindLong(2, j);
            sQLiteStatementPrepare.mo10177bindText(3, str2);
            sQLiteStatementPrepare.mo10177bindText(4, str3);
            sQLiteStatementPrepare.mo10177bindText(5, str2);
            sQLiteStatementPrepare.mo10177bindText(6, str4);
            sQLiteStatementPrepare.mo10177bindText(7, str5);
            if (str6 == null) {
                sQLiteStatementPrepare.mo10176bindNull(8);
            } else {
                sQLiteStatementPrepare.mo10177bindText(8, str6);
            }
            if (str7 == null) {
                sQLiteStatementPrepare.mo10176bindNull(9);
            } else {
                sQLiteStatementPrepare.mo10177bindText(9, str7);
            }
            if (str6 == null) {
                sQLiteStatementPrepare.mo10176bindNull(10);
            } else {
                sQLiteStatementPrepare.mo10177bindText(10, str6);
            }
            if (str7 == null) {
                sQLiteStatementPrepare.mo10176bindNull(11);
            } else {
                sQLiteStatementPrepare.mo10177bindText(11, str7);
            }
            if (str8 == null) {
                sQLiteStatementPrepare.mo10176bindNull(12);
            } else {
                sQLiteStatementPrepare.mo10177bindText(12, str8);
            }
            if (str9 == null) {
                sQLiteStatementPrepare.mo10176bindNull(13);
            } else {
                sQLiteStatementPrepare.mo10177bindText(13, str9);
            }
            if (str10 == null) {
                sQLiteStatementPrepare.mo10176bindNull(14);
            } else {
                sQLiteStatementPrepare.mo10177bindText(14, str10);
            }
            if (str11 == null) {
                sQLiteStatementPrepare.mo10176bindNull(15);
            } else {
                sQLiteStatementPrepare.mo10177bindText(15, str11);
            }
            if (str10 == null) {
                sQLiteStatementPrepare.mo10176bindNull(16);
            } else {
                sQLiteStatementPrepare.mo10177bindText(16, str10);
            }
            if (str11 == null) {
                sQLiteStatementPrepare.mo10176bindNull(17);
            } else {
                sQLiteStatementPrepare.mo10177bindText(17, str11);
            }
            if (str12 == null) {
                sQLiteStatementPrepare.mo10176bindNull(18);
            } else {
                sQLiteStatementPrepare.mo10177bindText(18, str12);
            }
            if (str13 == null) {
                sQLiteStatementPrepare.mo10176bindNull(19);
            } else {
                sQLiteStatementPrepare.mo10177bindText(19, str13);
            }
            sQLiteStatementPrepare.mo10177bindText(20, str2);
            sQLiteStatementPrepare.mo10177bindText(21, str3);
            sQLiteStatementPrepare.mo10177bindText(22, str2);
            sQLiteStatementPrepare.mo10177bindText(23, str5);
            sQLiteStatementPrepare.mo10177bindText(24, str2);
            sQLiteStatementPrepare.mo10177bindText(25, str3);
            sQLiteStatementPrepare.mo10177bindText(26, str2);
            sQLiteStatementPrepare.mo10177bindText(27, str4);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i2 = (int) sQLiteStatementPrepare.getLong(0);
                int i3 = (int) sQLiteStatementPrepare.getLong(1);
                String text = sQLiteStatementPrepare.getText(2);
                String text2 = sQLiteStatementPrepare.getText(3);
                String text3 = null;
                String text4 = sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4);
                String text5 = sQLiteStatementPrepare.getText(5);
                String text6 = sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6);
                String text7 = sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7);
                String text8 = sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8);
                String text9 = sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9);
                if (!sQLiteStatementPrepare.isNull(10)) {
                    text3 = sQLiteStatementPrepare.getText(10);
                }
                arrayList.add(new VodListSummary(i2, i3, text, text2, text4, text5, text6, text7, text8, text9, text3));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object searchVodFuzzyCandidates(final int i, final String str, final String str2, final String str3, final String str4, final String str5, final String str6, final String str7, final String str8, final int i2, Continuation<? super List<VodListSummary>> continuation) {
        final String str9 = "\n        SELECT id, source_id, stream_id, name, poster_url, type, category, container_extension, year, imdb, imdb_id\n        FROM vod_items\n        WHERE (? = -1 OR source_id = ?)\n          AND (\n            (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n            OR (? IS NOT NULL AND search_normalized_name LIKE '%' || ? || '%')\n          )\n        LIMIT ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda60
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.searchVodFuzzyCandidates$lambda$0(str9, i, str, str2, str3, str4, str5, str6, str7, str8, i2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List searchVodFuzzyCandidates$lambda$0(String str, int i, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        long j = i;
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            sQLiteStatementPrepare.mo10175bindLong(2, j);
            if (str2 == null) {
                sQLiteStatementPrepare.mo10176bindNull(3);
            } else {
                sQLiteStatementPrepare.mo10177bindText(3, str2);
            }
            if (str2 == null) {
                sQLiteStatementPrepare.mo10176bindNull(4);
            } else {
                sQLiteStatementPrepare.mo10177bindText(4, str2);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(5);
            } else {
                sQLiteStatementPrepare.mo10177bindText(5, str3);
            }
            if (str3 == null) {
                sQLiteStatementPrepare.mo10176bindNull(6);
            } else {
                sQLiteStatementPrepare.mo10177bindText(6, str3);
            }
            if (str4 == null) {
                sQLiteStatementPrepare.mo10176bindNull(7);
            } else {
                sQLiteStatementPrepare.mo10177bindText(7, str4);
            }
            if (str4 == null) {
                sQLiteStatementPrepare.mo10176bindNull(8);
            } else {
                sQLiteStatementPrepare.mo10177bindText(8, str4);
            }
            if (str5 == null) {
                sQLiteStatementPrepare.mo10176bindNull(9);
            } else {
                sQLiteStatementPrepare.mo10177bindText(9, str5);
            }
            if (str5 == null) {
                sQLiteStatementPrepare.mo10176bindNull(10);
            } else {
                sQLiteStatementPrepare.mo10177bindText(10, str5);
            }
            if (str6 == null) {
                sQLiteStatementPrepare.mo10176bindNull(11);
            } else {
                sQLiteStatementPrepare.mo10177bindText(11, str6);
            }
            if (str6 == null) {
                sQLiteStatementPrepare.mo10176bindNull(12);
            } else {
                sQLiteStatementPrepare.mo10177bindText(12, str6);
            }
            if (str7 == null) {
                sQLiteStatementPrepare.mo10176bindNull(13);
            } else {
                sQLiteStatementPrepare.mo10177bindText(13, str7);
            }
            if (str7 == null) {
                sQLiteStatementPrepare.mo10176bindNull(14);
            } else {
                sQLiteStatementPrepare.mo10177bindText(14, str7);
            }
            if (str8 == null) {
                sQLiteStatementPrepare.mo10176bindNull(15);
            } else {
                sQLiteStatementPrepare.mo10177bindText(15, str8);
            }
            if (str8 == null) {
                sQLiteStatementPrepare.mo10176bindNull(16);
            } else {
                sQLiteStatementPrepare.mo10177bindText(16, str8);
            }
            if (str9 == null) {
                sQLiteStatementPrepare.mo10176bindNull(17);
            } else {
                sQLiteStatementPrepare.mo10177bindText(17, str9);
            }
            if (str9 == null) {
                sQLiteStatementPrepare.mo10176bindNull(18);
            } else {
                sQLiteStatementPrepare.mo10177bindText(18, str9);
            }
            sQLiteStatementPrepare.mo10175bindLong(19, i2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i3 = (int) sQLiteStatementPrepare.getLong(0);
                int i4 = (int) sQLiteStatementPrepare.getLong(1);
                String text = sQLiteStatementPrepare.getText(2);
                String text2 = sQLiteStatementPrepare.getText(3);
                String text3 = null;
                String text4 = sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4);
                String text5 = sQLiteStatementPrepare.getText(5);
                String text6 = sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6);
                String text7 = sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7);
                String text8 = sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8);
                String text9 = sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9);
                if (!sQLiteStatementPrepare.isNull(10)) {
                    text3 = sQLiteStatementPrepare.getText(10);
                }
                arrayList.add(new VodListSummary(i3, i4, text, text2, text4, text5, text6, text7, text8, text9, text3));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getItemCountForSource(final int i, Continuation<? super Integer> continuation) {
        final String str = "SELECT COUNT(*) FROM vod_items WHERE source_id = ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda67
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Integer.valueOf(VodDao_Impl.getItemCountForSource$lambda$0(str, i, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int getItemCountForSource$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            return sQLiteStatementPrepare.step() ? (int) sQLiteStatementPrepare.getLong(0) : 0;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getTypeCountsForSource(final int i, Continuation<? super VodTypeCounts> continuation) {
        final String str = "\n        SELECT\n            COALESCE(SUM(CASE WHEN type = 'movie' THEN 1 ELSE 0 END), 0) AS movie_count,\n            COALESCE(SUM(CASE WHEN type = 'series' THEN 1 ELSE 0 END), 0) AS series_count\n        FROM vod_items\n        WHERE source_id = ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getTypeCountsForSource$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodTypeCounts getTypeCountsForSource$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            if (sQLiteStatementPrepare.step()) {
                VodTypeCounts vodTypeCounts = new VodTypeCounts((int) sQLiteStatementPrepare.getLong(0), (int) sQLiteStatementPrepare.getLong(1));
                sQLiteStatementPrepare.close();
                return vodTypeCounts;
            }
            throw new IllegalStateException("The query result was empty, but expected a single row to return a NON-NULL object of type 'com.gunes.tv.VodTypeCounts'.".toString());
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getMaxAddedTimestampForSource(final int i, Continuation<? super Long> continuation) {
        final String str = "SELECT MAX(added_timestamp) FROM vod_items WHERE source_id = ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getMaxAddedTimestampForSource$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Long getMaxAddedTimestampForSource$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            Long lValueOf = null;
            if (sQLiteStatementPrepare.step() && !sQLiteStatementPrepare.isNull(0)) {
                lValueOf = Long.valueOf(sQLiteStatementPrepare.getLong(0));
            }
            return lValueOf;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getAllWatchlistItems(Continuation<? super List<WatchlistItem>> continuation) {
        final String str = "SELECT * FROM watchlist_items ORDER BY added_timestamp DESC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda65
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getAllWatchlistItems$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllWatchlistItems$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new WatchlistItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getLong(columnIndexOrThrow7)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getRecentWatchlistItems(final int i, Continuation<? super List<WatchlistItem>> continuation) {
        final String str = "SELECT * FROM watchlist_items ORDER BY added_timestamp DESC LIMIT ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda31
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getRecentWatchlistItems$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getRecentWatchlistItems$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new WatchlistItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getLong(columnIndexOrThrow7)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getWatchlistItemBySourceAndStreamId(final int i, final String str, Continuation<? super WatchlistItem> continuation) {
        final String str2 = "SELECT * FROM watchlist_items WHERE source_id = ? AND stream_id = ? LIMIT 1";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda52
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getWatchlistItemBySourceAndStreamId$lambda$0(str2, i, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WatchlistItem getWatchlistItemBySourceAndStreamId$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            WatchlistItem watchlistItem = null;
            if (sQLiteStatementPrepare.step()) {
                watchlistItem = new WatchlistItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getLong(columnIndexOrThrow7));
            }
            return watchlistItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getWatchlistItemBySourceAndStreamIdRange(final int i, final String str, final String str2, Continuation<? super WatchlistItem> continuation) {
        final String str3 = "\n        SELECT * FROM watchlist_items\n        WHERE source_id = ? AND stream_id >= ? AND stream_id <= ?\n        ORDER BY added_timestamp DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda41
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getWatchlistItemBySourceAndStreamIdRange$lambda$0(str3, i, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WatchlistItem getWatchlistItemBySourceAndStreamIdRange$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str3);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            WatchlistItem watchlistItem = null;
            if (sQLiteStatementPrepare.step()) {
                watchlistItem = new WatchlistItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getLong(columnIndexOrThrow7));
            }
            return watchlistItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getWatchlistItemByStreamIdFamily(final int i, final String str, Continuation<? super WatchlistItem> continuation) {
        final String str2 = "\n        SELECT * FROM watchlist_items\n        WHERE source_id = ?\n          AND (\n              stream_id = ?\n              OR stream_id GLOB ? || '|*'\n              OR stream_id GLOB ? || '_*'\n          )\n        ORDER BY CASE WHEN stream_id = ? THEN 0 ELSE 1 END, added_timestamp DESC\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda49
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getWatchlistItemByStreamIdFamily$lambda$0(str2, i, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WatchlistItem getWatchlistItemByStreamIdFamily$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str2);
            sQLiteStatementPrepare.mo10177bindText(4, str2);
            sQLiteStatementPrepare.mo10177bindText(5, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            WatchlistItem watchlistItem = null;
            if (sQLiteStatementPrepare.step()) {
                watchlistItem = new WatchlistItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.isNull(columnIndexOrThrow5) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getLong(columnIndexOrThrow7));
            }
            return watchlistItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object isInWatchlist(final int i, final String str, Continuation<? super Integer> continuation) {
        final String str2 = "SELECT COUNT(*) FROM watchlist_items WHERE source_id = ? AND stream_id = ?";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Integer.valueOf(VodDao_Impl.isInWatchlist$lambda$0(str2, i, str, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int isInWatchlist$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            return sQLiteStatementPrepare.step() ? (int) sQLiteStatementPrepare.getLong(0) : 0;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemBySourceAndStreamId(final int i, final String str, Continuation<? super VodItem> continuation) {
        final String str2 = "SELECT * FROM vod_items WHERE source_id = ? AND stream_id = ? LIMIT 1";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda75
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemBySourceAndStreamId$lambda$0(str2, i, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodItem getVodItemBySourceAndStreamId$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            VodItem vodItem = null;
            if (sQLiteStatementPrepare.step()) {
                vodItem = new VodItem((int) sQLiteStatementPrepare.getLong(columnIndexOrThrow), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8), sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9), sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12), sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13), sQLiteStatementPrepare.isNull(columnIndexOrThrow14) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow14), sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15), sQLiteStatementPrepare.isNull(columnIndexOrThrow16) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow16), sQLiteStatementPrepare.isNull(columnIndexOrThrow17) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow17), sQLiteStatementPrepare.isNull(columnIndexOrThrow18) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow18), sQLiteStatementPrepare.isNull(columnIndexOrThrow19) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow19));
            }
            return vodItem;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object getVodItemsBySourceNameAndType(final int i, final String str, final String str2, Continuation<? super List<VodItem>> continuation) {
        final String str3 = "SELECT * FROM vod_items WHERE source_id = ? AND type = ? AND name = ? ORDER BY id DESC LIMIT 10";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda19
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.getVodItemsBySourceNameAndType$lambda$0(str3, i, str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getVodItemsBySourceNameAndType$lambda$0(String str, int i, String str2, String str3, SQLiteConnection _connection) {
        int i2;
        String text;
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str3);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_id_internal");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "poster_url");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "type");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "plot");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "playback_url");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "container_extension");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "added_timestamp");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "year");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "platform");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "trailer");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cover_image_url");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "imdb_id");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "search_normalized_name");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                int i3 = columnIndexOrThrow14;
                ArrayList arrayList2 = arrayList;
                int i4 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow);
                int i5 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2);
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow3);
                int i6 = columnIndexOrThrow2;
                int i7 = columnIndexOrThrow3;
                int i8 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow4);
                String text3 = sQLiteStatementPrepare.getText(columnIndexOrThrow5);
                String text4 = sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6);
                String text5 = sQLiteStatementPrepare.getText(columnIndexOrThrow7);
                String text6 = sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8);
                String text7 = sQLiteStatementPrepare.isNull(columnIndexOrThrow9) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow9);
                String text8 = sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10);
                String text9 = sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11);
                long j = sQLiteStatementPrepare.getLong(columnIndexOrThrow12);
                String text10 = sQLiteStatementPrepare.isNull(columnIndexOrThrow13) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow13);
                if (sQLiteStatementPrepare.isNull(i3)) {
                    i2 = columnIndexOrThrow;
                    text = null;
                } else {
                    i2 = columnIndexOrThrow;
                    text = sQLiteStatementPrepare.getText(i3);
                }
                String text11 = sQLiteStatementPrepare.isNull(columnIndexOrThrow15) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow15);
                int i9 = columnIndexOrThrow15;
                int i10 = columnIndexOrThrow16;
                String text12 = sQLiteStatementPrepare.isNull(i10) ? null : sQLiteStatementPrepare.getText(i10);
                columnIndexOrThrow16 = i10;
                int i11 = columnIndexOrThrow17;
                String text13 = sQLiteStatementPrepare.isNull(i11) ? null : sQLiteStatementPrepare.getText(i11);
                columnIndexOrThrow17 = i11;
                int i12 = columnIndexOrThrow18;
                String text14 = sQLiteStatementPrepare.isNull(i12) ? null : sQLiteStatementPrepare.getText(i12);
                columnIndexOrThrow18 = i12;
                int i13 = columnIndexOrThrow19;
                arrayList2.add(new VodItem(i4, i5, text2, i8, text3, text4, text5, text6, text7, text8, text9, j, text10, text, text11, text12, text13, text14, sQLiteStatementPrepare.isNull(i13) ? null : sQLiteStatementPrepare.getText(i13)));
                columnIndexOrThrow19 = i13;
                columnIndexOrThrow2 = i6;
                columnIndexOrThrow = i2;
                arrayList = arrayList2;
                columnIndexOrThrow15 = i9;
                columnIndexOrThrow14 = i3;
                columnIndexOrThrow3 = i7;
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object deleteSourceById(final int i, Continuation<? super Unit> continuation) {
        final String str = "DELETE FROM vod_sources WHERE id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda35
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.deleteSourceById$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit deleteSourceById$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object deleteItemsBySourceId(final int i, Continuation<? super Unit> continuation) {
        final String str = "DELETE FROM vod_items WHERE source_id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda78
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.deleteItemsBySourceId$lambda$0(str, i, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit deleteItemsBySourceId$lambda$0(String str, int i, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object deletePlaybackState(final String str, Continuation<? super Unit> continuation) {
        final String str2 = "DELETE FROM playback_state WHERE stream_id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda58
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.deletePlaybackState$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit deletePlaybackState$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object deleteItemsByStreamIds(final int i, final List<String> list, Continuation<? super Unit> continuation) {
        StringBuilder sb = new StringBuilder();
        sb.append("DELETE FROM vod_items WHERE source_id = ? AND stream_id IN (");
        StringUtil.appendPlaceholders(sb, list.size());
        sb.append(")");
        final String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.deleteItemsByStreamIds$lambda$0(string, i, list, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit deleteItemsByStreamIds$lambda$0(String str, int i, List list, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            Iterator it = list.iterator();
            int i2 = 2;
            while (it.hasNext()) {
                sQLiteStatementPrepare.mo10177bindText(i2, (String) it.next());
                i2++;
            }
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object removeWatchlistItem(final int i, final String str, Continuation<? super Unit> continuation) {
        final String str2 = "DELETE FROM watchlist_items WHERE source_id = ? AND stream_id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda39
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.removeWatchlistItem$lambda$0(str2, i, str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit removeWatchlistItem$lambda$0(String str, int i, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, i);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object clearAllVodItems(Continuation<? super Unit> continuation) {
        final String str = "DELETE FROM vod_items";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda68
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.clearAllVodItems$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit clearAllVodItems$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object clearAllVodSources(Continuation<? super Unit> continuation) {
        final String str = "DELETE FROM vod_sources";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda32
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.clearAllVodSources$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit clearAllVodSources$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object clearAllPlaybackStates(Continuation<? super Unit> continuation) {
        final String str = "DELETE FROM playback_state";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda55
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.clearAllPlaybackStates$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit clearAllPlaybackStates$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.VodDao
    public Object clearAllWatchlistItems(Continuation<? super Unit> continuation) {
        final String str = "DELETE FROM watchlist_items";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda50
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDao_Impl.clearAllWatchlistItems$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit clearAllWatchlistItems$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    private final void __fetchRelationshipvodSourcesAscomGunesTvVodSource(final SQLiteConnection _connection, LongSparseArray<VodSource> _map) {
        if (_map.isEmpty()) {
            return;
        }
        if (_map.size() > 999) {
            RelationUtil.recursiveFetchLongSparseArray(_map, false, new Function1() { // from class: com.gunes.tv.VodDao_Impl$$ExternalSyntheticLambda16
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return VodDao_Impl.__fetchRelationshipvodSourcesAscomGunesTvVodSource$lambda$0(this.f$0, _connection, (LongSparseArray) obj);
                }
            });
            return;
        }
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT `id`,`name`,`source_type`,`serverUrl`,`userAgent`,`referer`,`origin`,`username`,`password`,`mac_address`,`cookie`,`poster_url` FROM `vod_sources` WHERE `id` IN (");
        StringUtil.appendPlaceholders(sb, _map.size());
        sb.append(")");
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(string);
        int size = _map.size();
        int i = 1;
        for (int i2 = 0; i2 < size; i2++) {
            sQLiteStatementPrepare.mo10175bindLong(i, _map.keyAt(i2));
            i++;
        }
        try {
            int columnIndex = SQLiteStatementUtil.getColumnIndex(sQLiteStatementPrepare, "id");
            if (columnIndex != -1) {
                while (sQLiteStatementPrepare.step()) {
                    long j = sQLiteStatementPrepare.getLong(columnIndex);
                    if (_map.containsKey(j)) {
                        int i3 = (int) sQLiteStatementPrepare.getLong(0);
                        String text = sQLiteStatementPrepare.getText(1);
                        VodSource.SourceType sourceType = this.__converters.toSourceType(sQLiteStatementPrepare.isNull(2) ? null : sQLiteStatementPrepare.getText(2));
                        if (sourceType == null) {
                            throw new IllegalStateException("Expected NON-NULL 'com.gunes.tv.VodSource.SourceType', but it was NULL.".toString());
                        }
                        _map.put(j, new VodSource(i3, text, sourceType, sQLiteStatementPrepare.getText(3), sQLiteStatementPrepare.isNull(4) ? null : sQLiteStatementPrepare.getText(4), sQLiteStatementPrepare.isNull(5) ? null : sQLiteStatementPrepare.getText(5), sQLiteStatementPrepare.isNull(6) ? null : sQLiteStatementPrepare.getText(6), sQLiteStatementPrepare.isNull(7) ? null : sQLiteStatementPrepare.getText(7), sQLiteStatementPrepare.isNull(8) ? null : sQLiteStatementPrepare.getText(8), sQLiteStatementPrepare.isNull(9) ? null : sQLiteStatementPrepare.getText(9), sQLiteStatementPrepare.isNull(10) ? null : sQLiteStatementPrepare.getText(10), sQLiteStatementPrepare.isNull(11) ? null : sQLiteStatementPrepare.getText(11)));
                    }
                }
                sQLiteStatementPrepare.close();
                return;
            }
            sQLiteStatementPrepare.close();
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit __fetchRelationshipvodSourcesAscomGunesTvVodSource$lambda$0(VodDao_Impl vodDao_Impl, SQLiteConnection sQLiteConnection, LongSparseArray _tmpMap) {
        Intrinsics.checkNotNullParameter(_tmpMap, "_tmpMap");
        vodDao_Impl.__fetchRelationshipvodSourcesAscomGunesTvVodSource(sQLiteConnection, _tmpMap);
        return Unit.INSTANCE;
    }

    /* JADX INFO: compiled from: VodDao_Impl.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u00060\u0005¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/VodDao_Impl$Companion;", "", "<init>", "()V", "getRequiredConverters", "", "Lkotlin/reflect/KClass;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final List<KClass<?>> getRequiredConverters() {
            return CollectionsKt.emptyList();
        }
    }
}
