package com.google.android.gms.internal.ads;

import android.util.SparseArray;
import androidx.media3.common.MimeTypes;
import androidx.media3.extractor.ts.TsExtractor;
import com.google.common.primitives.SignedBytes;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapa implements zzaqq {
    private final List zza;

    public zzapa() {
        this(0);
    }

    public zzapa(int i, List list) {
        this.zza = list;
    }

    private final zzaqg zzc(zzaqp zzaqpVar) {
        return new zzaqg(zze(zzaqpVar), MimeTypes.VIDEO_MP2T);
    }

    private final zzaqv zzd(zzaqp zzaqpVar) {
        return new zzaqv(zze(zzaqpVar), MimeTypes.VIDEO_MP2T);
    }

    private final List zze(zzaqp zzaqpVar) {
        String str;
        int i;
        List listSingletonList;
        zzes zzesVar = new zzes(zzaqpVar.zze);
        List arrayList = this.zza;
        while (zzesVar.zzd() > 0) {
            int iZzs = zzesVar.zzs();
            int iZzg = zzesVar.zzg() + zzesVar.zzs();
            if (iZzs == 134) {
                arrayList = new ArrayList();
                int iZzs2 = zzesVar.zzs() & 31;
                for (int i2 = 0; i2 < iZzs2; i2++) {
                    String strZzK = zzesVar.zzK(3, StandardCharsets.UTF_8);
                    int iZzs3 = zzesVar.zzs();
                    boolean z = (iZzs3 & 128) != 0;
                    if (z) {
                        i = iZzs3 & 63;
                        str = "application/cea-708";
                    } else {
                        str = "application/cea-608";
                        i = 1;
                    }
                    byte bZzs = (byte) zzesVar.zzs();
                    zzesVar.zzk(1);
                    if (z) {
                        int i3 = bZzs & SignedBytes.MAX_POWER_OF_TWO;
                        int i4 = zzdp.zza;
                        listSingletonList = Collections.singletonList(i3 != 0 ? new byte[]{1} : new byte[]{0});
                    } else {
                        listSingletonList = null;
                    }
                    zzt zztVar = new zzt();
                    zztVar.zzn(str);
                    zztVar.zze(strZzK);
                    zztVar.zzK(i);
                    zztVar.zzq(listSingletonList);
                    arrayList.add(zztVar.zzN());
                }
            }
            zzesVar.zzh(iZzg);
        }
        return arrayList;
    }

    @Override // com.google.android.gms.internal.ads.zzaqq
    public final SparseArray zza() {
        return new SparseArray();
    }

    public zzapa(int i) {
        this.zza = zzgvm.zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzaqq
    public final zzaqs zzb(int i, zzaqp zzaqpVar) {
        if (i != 2) {
            if (i == 3 || i == 4) {
                return new zzapw(new zzapp(zzaqpVar.zzb, zzaqpVar.zza(), MimeTypes.VIDEO_MP2T));
            }
            if (i == 21) {
                return new zzapw(new zzapn(MimeTypes.VIDEO_MP2T));
            }
            if (i == 27) {
                return new zzapw(new zzapk(zzc(zzaqpVar), false, false, MimeTypes.VIDEO_MP2T));
            }
            if (i == 36) {
                return new zzapw(new zzapm(zzc(zzaqpVar), MimeTypes.VIDEO_MP2T));
            }
            if (i == 45) {
                return new zzapw(new zzapq(MimeTypes.VIDEO_MP2T));
            }
            if (i == 89) {
                return new zzapw(new zzapc(zzaqpVar.zzd, MimeTypes.VIDEO_MP2T));
            }
            if (i == 172) {
                return new zzapw(new zzaow(zzaqpVar.zzb, zzaqpVar.zza(), MimeTypes.VIDEO_MP2T));
            }
            if (i == 257) {
                return new zzaqe(new zzapv(MimeTypes.APPLICATION_AIT, MimeTypes.VIDEO_MP2T));
            }
            if (i != 128) {
                if (i != 129) {
                    if (i != 138) {
                        if (i == 139) {
                            return new zzapw(new zzapb(zzaqpVar.zzb, zzaqpVar.zza(), 5408, MimeTypes.VIDEO_MP2T));
                        }
                        switch (i) {
                            case 15:
                                return new zzapw(new zzaoz(false, zzaqpVar.zzb, zzaqpVar.zza(), MimeTypes.VIDEO_MP2T));
                            case 16:
                                return new zzapw(new zzapi(zzd(zzaqpVar), MimeTypes.VIDEO_MP2T));
                            case 17:
                                return new zzapw(new zzapo(zzaqpVar.zzb, zzaqpVar.zza(), MimeTypes.VIDEO_MP2T));
                            default:
                                switch (i) {
                                    case 134:
                                        return new zzaqe(new zzapv("application/x-scte35", MimeTypes.VIDEO_MP2T));
                                    case 135:
                                        break;
                                    case TsExtractor.TS_STREAM_TYPE_DTS_HD /* 136 */:
                                        break;
                                    default:
                                        return null;
                                }
                                break;
                        }
                    }
                    return new zzapw(new zzapb(zzaqpVar.zzb, zzaqpVar.zza(), 4096, MimeTypes.VIDEO_MP2T));
                }
                return new zzapw(new zzaot(zzaqpVar.zzb, zzaqpVar.zza(), MimeTypes.VIDEO_MP2T));
            }
        }
        return new zzapw(new zzapf(zzd(zzaqpVar), MimeTypes.VIDEO_MP2T));
    }
}
