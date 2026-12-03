package com.google.android.gms.internal.mlkit_translate;

import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.util.Arrays;
import java.util.Objects;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzda implements Closeable {
    private final Reader zzb;
    private long zzi;
    private int zzj;
    private int[] zzk;
    private String[] zzm;
    private int[] zzn;
    private zzcj zzc = zzcj.LEGACY_STRICT;
    private final char[] zzd = new char[1024];
    private int zze = 0;
    private int zzf = 0;
    private int zzg = 0;
    private int zzh = 0;
    int zza = 0;
    private int zzl = 1;

    static {
        zzcl.zza = new zzcz();
    }

    public zzda(Reader reader) {
        int[] iArr = new int[32];
        this.zzk = iArr;
        iArr[0] = 6;
        this.zzm = new String[32];
        this.zzn = new int[32];
        this.zzb = (Reader) Objects.requireNonNull(reader, "in == null");
    }

    private final int zzo(boolean z) throws IOException {
        int i = this.zze;
        int i2 = this.zzf;
        while (true) {
            if (i == i2) {
                this.zze = i;
                if (!zzw(1)) {
                    if (z) {
                        throw new EOFException("End of input".concat(zzc()));
                    }
                    return -1;
                }
                i = this.zze;
                i2 = this.zzf;
            }
            char[] cArr = this.zzd;
            int i3 = i + 1;
            char c = cArr[i];
            if (c == '\n') {
                this.zzg++;
                this.zzh = i3;
            } else if (c != ' ' && c != '\r' && c != '\t') {
                if (c == '/') {
                    this.zze = i3;
                    if (i3 == i2) {
                        this.zze = i;
                        boolean zZzw = zzw(2);
                        this.zze++;
                        if (!zZzw) {
                            return 47;
                        }
                    }
                    zzt();
                    int i4 = this.zze;
                    char c2 = cArr[i4];
                    if (c2 == '*') {
                        this.zze = i4 + 1;
                        while (true) {
                            if (this.zze + 2 > this.zzf && !zzw(2)) {
                                throw zzp("Unterminated comment");
                            }
                            char[] cArr2 = this.zzd;
                            int i5 = this.zze;
                            if (cArr2[i5] != '\n') {
                                int i6 = 0;
                                while (true) {
                                    if (i6 >= 2) {
                                        i = this.zze + 2;
                                        i2 = this.zzf;
                                        break;
                                    }
                                    if (this.zzd[this.zze + i6] != "*/".charAt(i6)) {
                                        break;
                                    }
                                    i6++;
                                }
                            } else {
                                this.zzg++;
                                this.zzh = i5 + 1;
                            }
                            this.zze++;
                        }
                    } else {
                        if (c2 != '/') {
                            return 47;
                        }
                        this.zze = i4 + 1;
                        zzv();
                        i = this.zze;
                        i2 = this.zzf;
                    }
                } else {
                    if (c != '#') {
                        this.zze = i3;
                        return c;
                    }
                    this.zze = i3;
                    zzt();
                    zzv();
                    i = this.zze;
                    i2 = this.zzf;
                }
            }
            i = i3;
        }
    }

    private final zzdd zzp(String str) throws zzdd {
        throw new zzdd(str + zzc() + "\nSee https://github.com/google/gson/blob/main/Troubleshooting.md#malformed-json");
    }

    private final IllegalStateException zzq(String str) throws IOException {
        int iZzn = zzn();
        String strZza = zzdb.zza(zzn());
        String strZzc = zzc();
        StringBuilder sb = new StringBuilder("Expected ");
        sb.append(str);
        sb.append(" but was ");
        sb.append(strZza);
        sb.append(strZzc);
        sb.append("\nSee ");
        sb.append("https://github.com/google/gson/blob/main/Troubleshooting.md#".concat(iZzn == 9 ? "adapter-not-null-safe" : "unexpected-json-structure"));
        return new IllegalStateException(sb.toString());
    }

    private final String zzr(char c) throws IOException {
        char[] cArr;
        int i;
        StringBuilder sb = null;
        do {
            int i2 = this.zze;
            int i3 = this.zzf;
            int i4 = i2;
            while (true) {
                cArr = this.zzd;
                if (i2 < i3) {
                    int i5 = i2 + 1;
                    char c2 = cArr[i2];
                    if (this.zzc == zzcj.STRICT && c2 < ' ') {
                        throw zzp("Unescaped control characters (\\u0000-\\u001F) are not allowed in strict mode");
                    }
                    if (c2 == c) {
                        int i6 = (i5 - i4) - 1;
                        this.zze = i5;
                        if (sb == null) {
                            return new String(cArr, i4, i6);
                        }
                        sb.append(cArr, i4, i6);
                        return sb.toString();
                    }
                    char c3 = '\n';
                    if (c2 == '\\') {
                        int i7 = i5 - i4;
                        int i8 = i7 - 1;
                        this.zze = i5;
                        if (sb == null) {
                            sb = new StringBuilder(Math.max(i7 + i7, 16));
                        }
                        sb.append(cArr, i4, i8);
                        if (this.zze == this.zzf && !zzw(1)) {
                            throw zzp("Unterminated escape sequence");
                        }
                        char[] cArr2 = this.zzd;
                        int i9 = this.zze;
                        int i10 = i9 + 1;
                        this.zze = i10;
                        char c4 = cArr2[i9];
                        if (c4 != '\n') {
                            if (c4 == '\"') {
                                c3 = c4;
                            } else {
                                if (c4 != '\'') {
                                    if (c4 != '/' && c4 != '\\') {
                                        if (c4 == 'b') {
                                            c3 = '\b';
                                        } else if (c4 == 'f') {
                                            c3 = '\f';
                                        } else if (c4 != 'n') {
                                            if (c4 == 'r') {
                                                c3 = '\r';
                                            } else if (c4 == 't') {
                                                c3 = '\t';
                                            } else {
                                                if (c4 != 'u') {
                                                    throw zzp("Invalid escape sequence");
                                                }
                                                if (i9 + 5 > this.zzf && !zzw(4)) {
                                                    throw zzp("Unterminated escape sequence");
                                                }
                                                int i11 = this.zze;
                                                int i12 = i11 + 4;
                                                int i13 = 0;
                                                while (i11 < i12) {
                                                    char[] cArr3 = this.zzd;
                                                    int i14 = i13 << 4;
                                                    char c5 = cArr3[i11];
                                                    if (c5 >= '0' && c5 <= '9') {
                                                        i = c5 - '0';
                                                    } else if (c5 >= 'a' && c5 <= 'f') {
                                                        i = c5 - 'W';
                                                    } else {
                                                        if (c5 < 'A' || c5 > 'F') {
                                                            throw zzp("Malformed Unicode escape \\u".concat(new String(cArr3, this.zze, 4)));
                                                        }
                                                        i = c5 - '7';
                                                    }
                                                    i13 = i14 + i;
                                                    i11++;
                                                }
                                                this.zze += 4;
                                                c3 = (char) i13;
                                            }
                                        }
                                    }
                                }
                                c3 = c4;
                            }
                            sb.append(c3);
                            i4 = this.zze;
                            i3 = this.zzf;
                            i2 = i4;
                        } else {
                            if (this.zzc == zzcj.STRICT) {
                                throw zzp("Cannot escape a newline character in strict mode");
                            }
                            this.zzg++;
                            this.zzh = i10;
                        }
                        if (this.zzc == zzcj.STRICT) {
                            throw zzp("Invalid escaped character \"'\" in strict mode");
                        }
                        c3 = c4;
                        sb.append(c3);
                        i4 = this.zze;
                        i3 = this.zzf;
                        i2 = i4;
                    } else {
                        if (c2 == '\n') {
                            this.zzg++;
                            this.zzh = i5;
                        }
                        i2 = i5;
                    }
                }
            }
            int i15 = i2 - i4;
            if (sb == null) {
                sb = new StringBuilder(Math.max(i15 + i15, 16));
            }
            sb.append(cArr, i4, i15);
            this.zze = i2;
        } while (zzw(1));
        throw zzp("Unterminated string");
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:32:0x0042. Please report as an issue. */
    private final String zzs() throws IOException {
        String string;
        int i = 0;
        StringBuilder sb = null;
        while (true) {
            int i2 = 0;
            while (true) {
                int i3 = this.zze + i2;
                if (i3 < this.zzf) {
                    char c = this.zzd[i3];
                    if (c != '\t' && c != '\n' && c != '\f' && c != '\r' && c != ' ') {
                        if (c != '#') {
                            if (c != ',') {
                                if (c != '/' && c != '=') {
                                    if (c != '{' && c != '}' && c != ':') {
                                        if (c != ';') {
                                            switch (c) {
                                                case '[':
                                                case ']':
                                                    break;
                                                case '\\':
                                                    break;
                                                default:
                                                    i2++;
                                                    break;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        zzt();
                    }
                    i = i2;
                } else if (i2 >= 1024) {
                    if (sb == null) {
                        sb = new StringBuilder(Math.max(i2, 16));
                    }
                    sb.append(this.zzd, this.zze, i2);
                    this.zze += i2;
                    if (!zzw(1)) {
                    }
                } else if (!zzw(i2 + 1)) {
                    i = i2;
                }
                if (sb == null) {
                    string = new String(this.zzd, this.zze, i);
                } else {
                    sb.append(this.zzd, this.zze, i);
                    string = sb.toString();
                }
                this.zze += i;
                return string;
            }
        }
    }

    private final void zzt() throws zzdd {
        if (this.zzc != zzcj.LENIENT) {
            throw zzp("Use JsonReader.setStrictness(Strictness.LENIENT) to accept malformed JSON");
        }
    }

    private final void zzu(int i) throws zzdd {
        int i2 = this.zzl;
        if (i2 - 1 >= 1280) {
            throw new zzdd("Nesting limit 1280 reached" + zzc());
        }
        int[] iArr = this.zzk;
        if (i2 == iArr.length) {
            int i3 = i2 + i2;
            this.zzk = Arrays.copyOf(iArr, i3);
            this.zzn = Arrays.copyOf(this.zzn, i3);
            this.zzm = (String[]) Arrays.copyOf(this.zzm, i3);
        }
        int[] iArr2 = this.zzk;
        int i4 = this.zzl;
        this.zzl = i4 + 1;
        iArr2[i4] = i;
    }

    private final void zzv() throws IOException {
        char c;
        do {
            if (this.zze >= this.zzf && !zzw(1)) {
                return;
            }
            char[] cArr = this.zzd;
            int i = this.zze;
            int i2 = i + 1;
            this.zze = i2;
            c = cArr[i];
            if (c == '\n') {
                this.zzg++;
                this.zzh = i2;
                return;
            }
        } while (c != '\r');
    }

    private final boolean zzw(int i) throws IOException {
        int i2;
        int i3 = this.zzh;
        int i4 = this.zze;
        this.zzh = i3 - i4;
        char[] cArr = this.zzd;
        int i5 = this.zzf;
        if (i5 != i4) {
            int i6 = i5 - i4;
            this.zzf = i6;
            System.arraycopy(cArr, i4, cArr, 0, i6);
        } else {
            this.zzf = 0;
        }
        this.zze = 0;
        do {
            Reader reader = this.zzb;
            int i7 = this.zzf;
            int i8 = reader.read(cArr, i7, 1024 - i7);
            if (i8 == -1) {
                return false;
            }
            i2 = this.zzf + i8;
            this.zzf = i2;
            if (this.zzg == 0 && this.zzh == 0 && i2 > 0 && cArr[0] == 65279) {
                this.zze++;
                this.zzh = 1;
                i++;
            }
        } while (i2 < i);
        return true;
    }

    private final boolean zzx(char c) throws IOException {
        if (c == '\t' || c == '\n' || c == '\f' || c == '\r' || c == ' ') {
            return false;
        }
        if (c != '#') {
            if (c == ',') {
                return false;
            }
            if (c != '/' && c != '=') {
                if (c == '{' || c == '}' || c == ':') {
                    return false;
                }
                if (c != ';') {
                    switch (c) {
                        case '[':
                        case ']':
                            return false;
                        case '\\':
                            break;
                        default:
                            return true;
                    }
                }
            }
        }
        zzt();
        return false;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.zza = 0;
        this.zzk[0] = 8;
        this.zzl = 1;
        this.zzb.close();
    }

    public final String toString() {
        return String.valueOf(getClass().getSimpleName()).concat(zzc());
    }

    /* JADX WARN: Code duplicated, block: B:110:0x018f  */
    /* JADX WARN: Code duplicated, block: B:113:0x01a1  */
    /* JADX WARN: Code duplicated, block: B:116:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:120:0x01b5  */
    /* JADX WARN: Code duplicated, block: B:121:0x01bb A[PHI: r4 r7
      0x01bb: PHI (r4v11 int) = (r4v10 int), (r4v14 int) binds: [B:112:0x019f, B:120:0x01b5] A[DONT_GENERATE, DONT_INLINE]
      0x01bb: PHI (r7v14 int) = (r7v13 int), (r7v15 int) binds: [B:112:0x019f, B:120:0x01b5] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:123:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:125:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:164:0x0230  */
    /* JADX WARN: Code duplicated, block: B:165:0x0232  */
    /* JADX WARN: Code duplicated, block: B:167:0x0238 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:168:0x023a  */
    /* JADX WARN: Code duplicated, block: B:169:0x023c  */
    /* JADX WARN: Code duplicated, block: B:172:0x0242 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:174:0x0245 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:179:0x0259 A[DONT_INVERT, PHI: r8 r15
      0x0259: PHI (r8v18 int) = (r8v17 int), (r8v19 int) binds: [B:163:0x022e, B:178:0x0257] A[DONT_GENERATE, DONT_INLINE]
      0x0259: PHI (r15v12 int) = (r15v3 int), (r15v13 int) binds: [B:163:0x022e, B:178:0x0257] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:180:0x025b  */
    /* JADX WARN: Code duplicated, block: B:192:0x027c  */
    /* JADX WARN: Code duplicated, block: B:194:0x0282  */
    /* JADX WARN: Code duplicated, block: B:197:0x0287  */
    /* JADX WARN: Code duplicated, block: B:202:0x0296 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:203:0x0297  */
    /* JADX WARN: Code duplicated, block: B:205:0x02a3  */
    /* JADX WARN: Code duplicated, block: B:207:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:209:0x02b0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:214:0x02ba  */
    /* JADX WARN: Code duplicated, block: B:223:0x02d6  */
    /* JADX WARN: Code duplicated, block: B:225:0x02de  */
    /* JADX WARN: Code duplicated, block: B:241:0x0310 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:242:0x0312  */
    /* JADX WARN: Code duplicated, block: B:244:0x0316  */
    /* JADX WARN: Code duplicated, block: B:246:0x0328  */
    /* JADX WARN: Code duplicated, block: B:247:0x032b  */
    /* JADX WARN: Code duplicated, block: B:249:0x0330 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:251:0x0333  */
    /* JADX WARN: Code duplicated, block: B:253:0x0338  */
    /* JADX WARN: Code duplicated, block: B:255:0x0340  */
    /* JADX WARN: Code duplicated, block: B:264:0x01a5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:265:0x01a5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:266:0x01b0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x00ee A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:63:0x00f0  */
    /* JADX WARN: Code restructure failed: missing block: B:172:0x0242, code lost:
    
        if (r3 == 0) goto L176;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    final int zza() throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 837
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.mlkit_translate.zzda.zza():int");
    }

    public final zzcj zzb() {
        return this.zzc;
    }

    final String zzc() {
        int i = this.zzg + 1;
        int i2 = this.zze - this.zzh;
        StringBuilder sb = new StringBuilder("$");
        for (int i3 = 0; i3 < this.zzl; i3++) {
            int i4 = this.zzk[i3];
            switch (i4) {
                case 1:
                case 2:
                    int i5 = this.zzn[i3];
                    sb.append(AbstractJsonLexerKt.BEGIN_LIST);
                    sb.append(i5);
                    sb.append(AbstractJsonLexerKt.END_LIST);
                    break;
                case 3:
                case 4:
                case 5:
                    sb.append('.');
                    String str = this.zzm[i3];
                    if (str != null) {
                        sb.append(str);
                    }
                    break;
                case 6:
                case 7:
                case 8:
                    break;
                default:
                    throw new AssertionError("Unknown scope value: " + i4);
            }
        }
        return " at line " + i + " column " + (i2 + 1) + " path " + sb.toString();
    }

    public final String zzd() throws IOException {
        String strZzr;
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza == 14) {
            strZzr = zzs();
        } else if (iZza == 12) {
            strZzr = zzr('\'');
        } else {
            if (iZza != 13) {
                throw zzq("a name");
            }
            strZzr = zzr('\"');
        }
        this.zza = 0;
        this.zzm[this.zzl - 1] = strZzr;
        return strZzr;
    }

    public final String zze() throws IOException {
        String string;
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza == 10) {
            string = zzs();
        } else if (iZza == 8) {
            string = zzr('\'');
        } else if (iZza == 9) {
            string = zzr('\"');
        } else if (iZza == 11) {
            string = null;
        } else if (iZza == 15) {
            string = Long.toString(this.zzi);
        } else {
            if (iZza != 16) {
                throw zzq("a string");
            }
            String str = new String(this.zzd, this.zze, this.zzj);
            this.zze += this.zzj;
            string = str;
        }
        this.zza = 0;
        int[] iArr = this.zzn;
        int i = this.zzl - 1;
        iArr[i] = iArr[i] + 1;
        return string;
    }

    public final void zzf() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza != 3) {
            throw zzq("BEGIN_ARRAY");
        }
        zzu(1);
        this.zzn[this.zzl - 1] = 0;
        this.zza = 0;
    }

    public final void zzg() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza != 1) {
            throw zzq("BEGIN_OBJECT");
        }
        zzu(3);
        this.zza = 0;
    }

    public final void zzh() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza != 4) {
            throw zzq("END_ARRAY");
        }
        int i = this.zzl;
        this.zzl = i - 1;
        int[] iArr = this.zzn;
        int i2 = i - 2;
        iArr[i2] = iArr[i2] + 1;
        this.zza = 0;
    }

    public final void zzi() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza != 2) {
            throw zzq("END_OBJECT");
        }
        int i = this.zzl;
        int i2 = i - 1;
        this.zzl = i2;
        this.zzm[i2] = null;
        int[] iArr = this.zzn;
        int i3 = i - 2;
        iArr[i3] = iArr[i3] + 1;
        this.zza = 0;
    }

    public final void zzj() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza != 7) {
            throw zzq(AbstractJsonLexerKt.NULL);
        }
        this.zza = 0;
        int[] iArr = this.zzn;
        int i = this.zzl - 1;
        iArr[i] = iArr[i] + 1;
    }

    public final void zzk(zzcj zzcjVar) {
        Objects.requireNonNull(zzcjVar);
        this.zzc = zzcjVar;
    }

    public final boolean zzl() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        return (iZza == 2 || iZza == 4 || iZza == 17) ? false : true;
    }

    public final boolean zzm() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        if (iZza == 5) {
            this.zza = 0;
            int[] iArr = this.zzn;
            int i = this.zzl - 1;
            iArr[i] = iArr[i] + 1;
            return true;
        }
        if (iZza != 6) {
            throw zzq("a boolean");
        }
        this.zza = 0;
        int[] iArr2 = this.zzn;
        int i2 = this.zzl - 1;
        iArr2[i2] = iArr2[i2] + 1;
        return false;
    }

    public final int zzn() throws IOException {
        int iZza = this.zza;
        if (iZza == 0) {
            iZza = zza();
        }
        switch (iZza) {
            case 1:
                return 3;
            case 2:
                return 4;
            case 3:
                return 1;
            case 4:
                return 2;
            case 5:
            case 6:
                return 8;
            case 7:
                return 9;
            case 8:
            case 9:
            case 10:
            case 11:
                return 6;
            case 12:
            case 13:
            case 14:
                return 5;
            case 15:
            case 16:
                return 7;
            default:
                return 10;
        }
    }
}
