package com.google.android.gms.cast.framework;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import androidx.media3.exoplayer.rtsp.RtspHeaders;
import com.google.android.gms.cast.internal.Logger;
import com.google.android.gms.common.internal.Preconditions;
import com.google.android.gms.dynamic.IObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-cast-framework@@22.3.1 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class Session {
    private static final Logger zza = new Logger(RtspHeaders.SESSION);
    private final zzav zzb;
    private final zzbg zzc;

    protected Session(Context context, String str, String str2) {
        zzbg zzbgVar = new zzbg(this, null);
        this.zzc = zzbgVar;
        this.zzb = com.google.android.gms.internal.cast.zzay.zzb(context, str, str2, zzbgVar);
    }

    protected abstract void end(boolean z);

    public final String getCategory() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzg();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "getCategory", "zzav");
            }
        }
        return null;
    }

    public final String getSessionId() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzh();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "getSessionId", "zzav");
            }
        }
        return null;
    }

    public long getSessionRemainingTimeMs() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        return 0L;
    }

    public boolean isConnected() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzi();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "isConnected", "zzav");
            }
        }
        return false;
    }

    public boolean isConnecting() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzj();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "isConnecting", "zzav");
            }
        }
        return false;
    }

    public boolean isDisconnected() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzl();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "isDisconnected", "zzav");
            }
        }
        return true;
    }

    public boolean isDisconnecting() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzk();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "isDisconnecting", "zzav");
            }
        }
        return false;
    }

    public boolean isResuming() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzm();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "isResuming", "zzav");
            }
        }
        return false;
    }

    public boolean isSuspended() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzn();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "isSuspended", "zzav");
            }
        }
        return false;
    }

    protected final void notifyFailedToResumeSession(int i) {
        zzav zzavVar = this.zzb;
        if (zzavVar == null) {
            return;
        }
        try {
            zzavVar.zzt(i);
        } catch (RemoteException e) {
            zza.d(e, "Unable to call %s on %s.", "notifyFailedToResumeSession", "zzav");
        }
    }

    protected final void notifyFailedToStartSession(int i) {
        zzav zzavVar = this.zzb;
        if (zzavVar == null) {
            return;
        }
        try {
            zzavVar.zzq(i);
        } catch (RemoteException e) {
            zza.d(e, "Unable to call %s on %s.", "notifyFailedToStartSession", "zzav");
        }
    }

    protected final void notifySessionEnded(int i) {
        zzav zzavVar = this.zzb;
        if (zzavVar == null) {
            return;
        }
        try {
            zzavVar.zzr(i);
        } catch (RemoteException e) {
            zza.d(e, "Unable to call %s on %s.", "notifySessionEnded", "zzav");
        }
    }

    protected final void notifySessionResumed(boolean z) {
        zzav zzavVar = this.zzb;
        if (zzavVar == null) {
            return;
        }
        try {
            zzavVar.zzs(z);
        } catch (RemoteException e) {
            zza.d(e, "Unable to call %s on %s.", "notifySessionResumed", "zzav");
        }
    }

    protected final void notifySessionStarted(String str) {
        zzav zzavVar = this.zzb;
        if (zzavVar == null) {
            return;
        }
        try {
            zzavVar.zzp(str);
        } catch (RemoteException e) {
            zza.d(e, "Unable to call %s on %s.", "notifySessionStarted", "zzav");
        }
    }

    protected final void notifySessionSuspended(int i) {
        zzav zzavVar = this.zzb;
        if (zzavVar == null) {
            return;
        }
        try {
            zzavVar.zzu(i);
        } catch (RemoteException e) {
            zza.d(e, "Unable to call %s on %s.", "notifySessionSuspended", "zzav");
        }
    }

    protected void onResuming(Bundle bundle) {
    }

    protected void onStarting(Bundle bundle) {
    }

    protected abstract void resume(Bundle bundle);

    protected abstract void start(Bundle bundle);

    protected void zza(Bundle bundle) {
    }

    public final int zzm() {
        Preconditions.checkMainThread("Must be called from the main thread.");
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                if (zzavVar.zze() >= 211100000) {
                    return zzavVar.zzo();
                }
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "getSessionStartType", "zzav");
            }
        }
        return 0;
    }

    public final IObjectWrapper zzn() {
        zzav zzavVar = this.zzb;
        if (zzavVar != null) {
            try {
                return zzavVar.zzf();
            } catch (RemoteException e) {
                zza.d(e, "Unable to call %s on %s.", "getWrappedObject", "zzav");
            }
        }
        return null;
    }
}
