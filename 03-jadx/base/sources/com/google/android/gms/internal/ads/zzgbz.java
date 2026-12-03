package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.InputEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbz {
    private final zzgef zza;
    private final zzgfg zzb;
    private final zzgoc zzc;
    private final zzgph zzd;
    private final zzgdl zze;
    private final long zzf;
    private final zzilo zzg;
    private final long zzh;
    private final long zzi = System.currentTimeMillis();
    private final boolean zzj;
    private final long zzk;

    zzgbz(zzgef zzgefVar, zzgfg zzgfgVar, zzgoc zzgocVar, zzgph zzgphVar, zzgdl zzgdlVar, zzilo zziloVar, zzgcf zzgcfVar) {
        this.zza = zzgefVar;
        this.zzb = zzgfgVar;
        this.zzc = zzgocVar;
        this.zzd = zzgphVar;
        this.zze = zzgdlVar;
        this.zzf = zzgcfVar.zzj();
        this.zzg = zziloVar;
        this.zzh = zzgcfVar.zzi();
        this.zzj = zzgcfVar.zzs();
        this.zzk = zzgcfVar.zzr();
    }

    public final ListenableFuture zza() {
        return this.zza.zza();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String zzb(final Context context) {
        String string;
        boolean z = false;
        if (this.zzj) {
            if (System.currentTimeMillis() - this.zzi <= this.zzk) {
                z = true;
            }
        }
        zzgpf zzgpfVarZza = this.zzd.zza(3);
        try {
            try {
                try {
                    zzgpfVarZza.zza();
                    string = (String) zzhav.zzj(this.zza.zzb(), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgby
                        @Override // com.google.android.gms.internal.ads.zzhad
                        public final /* synthetic */ ListenableFuture zza(Object obj) {
                            return this.zza.zzg(context, (Void) obj);
                        }
                    }, zzhbm.zza()).get(z ? this.zzh : this.zzf, TimeUnit.MILLISECONDS);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    zzgpfVarZza.zzb(e);
                    string = "";
                } catch (ExecutionException e2) {
                    e = e2;
                    Throwable cause = e.getCause();
                    if (cause != null) {
                        e = cause;
                    }
                    zzgpfVarZza.zzb(e);
                    string = Integer.toString(3);
                }
            } catch (TimeoutException unused) {
                if (z) {
                    string = ((zzgii) this.zzg.zzb()).zza(true, this.zzi);
                } else {
                    this.zzd.zzb(56);
                    string = Integer.toString(17);
                }
            } catch (Throwable th) {
                zzgpfVarZza.zzb(th);
                throw th;
            }
            zzgpfVarZza.zzc();
            this.zze.zzb();
            return string;
        } catch (Throwable th2) {
            zzgpfVarZza.zzc();
            this.zze.zzb();
            throw th2;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 2, insn: 0x0079: IGET (r9 I:com.google.android.gms.internal.ads.zzgdl) = (r2 I:com.google.android.gms.internal.ads.zzgbz) com.google.android.gms.internal.ads.zzgbz.zze com.google.android.gms.internal.ads.zzgdl, block:B:32:0x0075 */
    /* JADX WARN: Type inference failed for: r2v4, types: [com.google.android.gms.internal.ads.zzgbz] */
    public final String zzc(final Context context, String str, final View view, final Activity activity) {
        final zzgbz zzgbzVar;
        ?? r2;
        String string;
        zzgpf zzgpfVarZza = this.zzd.zza(4);
        try {
            try {
                zzgpfVarZza.zza();
                final String str2 = null;
                zzgbzVar = this;
                try {
                    string = (String) zzhav.zzj(this.zza.zzb(), new zzhad(context, str2, view, activity) { // from class: com.google.android.gms.internal.ads.zzgbw
                        private final /* synthetic */ Context zzb;
                        private final /* synthetic */ View zzc;
                        private final /* synthetic */ Activity zzd;

                        {
                            this.zzc = view;
                            this.zzd = activity;
                        }

                        @Override // com.google.android.gms.internal.ads.zzhad
                        public final /* synthetic */ ListenableFuture zza(Object obj) {
                            return this.zza.zzh(this.zzb, null, this.zzc, this.zzd, (Void) obj);
                        }
                    }, zzhbm.zza()).get(zzgbzVar.zzf, TimeUnit.MILLISECONDS);
                } catch (InterruptedException e) {
                    e = e;
                    Thread.currentThread().interrupt();
                    zzgpfVarZza.zzb(e);
                    string = "";
                } catch (ExecutionException e2) {
                    e = e2;
                    ExecutionException executionException = e;
                    Throwable cause = executionException.getCause();
                    if (cause != null) {
                        executionException = cause;
                    }
                    zzgpfVarZza.zzb(executionException);
                    string = Integer.toString(3);
                } catch (TimeoutException unused) {
                    zzgbzVar.zzd.zzb(57);
                    string = Integer.toString(17);
                } catch (Throwable th) {
                    th = th;
                    Throwable th2 = th;
                    zzgpfVarZza.zzb(th2);
                    throw th2;
                }
            } catch (Throwable th3) {
                zzgpfVarZza.zzc();
                r2.zze.zzb();
                throw th3;
            }
        } catch (InterruptedException e3) {
            e = e3;
            zzgbzVar = this;
        } catch (ExecutionException e4) {
            e = e4;
            zzgbzVar = this;
        } catch (TimeoutException unused2) {
            zzgbzVar = this;
        } catch (Throwable th4) {
            th = th4;
        }
        zzgpfVarZza.zzc();
        zzgbzVar.zze.zzb();
        return string;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 2, insn: 0x0079: IGET (r9 I:com.google.android.gms.internal.ads.zzgdl) = (r2 I:com.google.android.gms.internal.ads.zzgbz) com.google.android.gms.internal.ads.zzgbz.zze com.google.android.gms.internal.ads.zzgdl, block:B:32:0x0075 */
    /* JADX WARN: Type inference failed for: r2v4, types: [com.google.android.gms.internal.ads.zzgbz] */
    public final String zzd(final Context context, final String str, final View view, Activity activity) {
        final zzgbz zzgbzVar;
        ?? r2;
        String string;
        zzgpf zzgpfVarZza = this.zzd.zza(5);
        try {
            try {
                zzgpfVarZza.zza();
                final Activity activity2 = null;
                zzgbzVar = this;
                try {
                    string = (String) zzhav.zzj(this.zza.zzb(), new zzhad(context, str, view, activity2) { // from class: com.google.android.gms.internal.ads.zzgbx
                        private final /* synthetic */ Context zzb;
                        private final /* synthetic */ String zzc;
                        private final /* synthetic */ View zzd;

                        @Override // com.google.android.gms.internal.ads.zzhad
                        public final /* synthetic */ ListenableFuture zza(Object obj) {
                            return this.zza.zzi(this.zzb, this.zzc, this.zzd, null, (Void) obj);
                        }
                    }, zzhbm.zza()).get(zzgbzVar.zzf, TimeUnit.MILLISECONDS);
                } catch (InterruptedException e) {
                    e = e;
                    Thread.currentThread().interrupt();
                    zzgpfVarZza.zzb(e);
                    string = "";
                } catch (ExecutionException e2) {
                    e = e2;
                    ExecutionException executionException = e;
                    Throwable cause = executionException.getCause();
                    if (cause != null) {
                        executionException = cause;
                    }
                    zzgpfVarZza.zzb(executionException);
                    string = Integer.toString(3);
                } catch (TimeoutException unused) {
                    zzgbzVar.zzd.zzb(58);
                    string = Integer.toString(17);
                } catch (Throwable th) {
                    th = th;
                    Throwable th2 = th;
                    zzgpfVarZza.zzb(th2);
                    throw th2;
                }
            } catch (Throwable th3) {
                zzgpfVarZza.zzc();
                r2.zze.zzb();
                throw th3;
            }
        } catch (InterruptedException e3) {
            e = e3;
            zzgbzVar = this;
        } catch (ExecutionException e4) {
            e = e4;
            zzgbzVar = this;
        } catch (TimeoutException unused2) {
            zzgbzVar = this;
        } catch (Throwable th4) {
            th = th4;
        }
        zzgpfVarZza.zzc();
        zzgbzVar.zze.zzb();
        return string;
    }

    public final void zze(List list) {
        this.zzc.zza(list);
    }

    public final void zzf(InputEvent inputEvent) {
        this.zzb.zze(inputEvent);
    }

    final /* synthetic */ ListenableFuture zzg(Context context, Void r2) {
        return this.zzb.zzb(context);
    }

    final /* synthetic */ ListenableFuture zzh(Context context, String str, View view, Activity activity, Void r5) {
        return this.zzb.zzc(context, null, view, activity);
    }

    final /* synthetic */ ListenableFuture zzi(Context context, String str, View view, Activity activity, Void r5) {
        return this.zzb.zzd(context, str, view, null);
    }

    public final int zzj() {
        return this.zzb.zzh();
    }
}
