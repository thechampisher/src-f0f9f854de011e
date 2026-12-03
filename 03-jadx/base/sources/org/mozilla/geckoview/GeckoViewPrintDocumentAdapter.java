package org.mozilla.geckoview;

import android.content.Context;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import android.print.PageRange;
import android.print.PrintAttributes;
import android.print.PrintDocumentAdapter;
import android.print.PrintDocumentInfo;
import android.util.Log;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoViewPrintDocumentAdapter extends PrintDocumentAdapter {
    private static final String LOGTAG = "GVPrintDocumentAdapter";
    private static final String PRINT_NAME_DEFAULT = "Document";
    private Boolean mDoDeleteTmpPdf;
    private GeckoResult<File> mGeneratedPdfFile;
    private File mPdfFile;
    private GeckoResult<Boolean> mPrintDialogFinish;
    private String mPrintName;

    public GeckoViewPrintDocumentAdapter(InputStream inputStream, Context context) {
        this.mPrintName = PRINT_NAME_DEFAULT;
        this.mPrintDialogFinish = null;
        this.mDoDeleteTmpPdf = true;
        this.mGeneratedPdfFile = pdfInputStreamToFile(inputStream, context);
    }

    public GeckoViewPrintDocumentAdapter(InputStream inputStream, Context context, GeckoResult<Boolean> geckoResult) {
        this.mPrintName = PRINT_NAME_DEFAULT;
        this.mPrintDialogFinish = null;
        this.mDoDeleteTmpPdf = true;
        this.mGeneratedPdfFile = pdfInputStreamToFile(inputStream, context);
        this.mPrintDialogFinish = geckoResult;
    }

    public GeckoViewPrintDocumentAdapter(File file) {
        this.mPrintName = PRINT_NAME_DEFAULT;
        this.mPrintDialogFinish = null;
        this.mPdfFile = file;
        this.mDoDeleteTmpPdf = false;
        this.mPrintName = this.mPdfFile.getName();
    }

    public static File makeTempPdfFile(InputStream inputStream, Context context) {
        File fileCreateTempFile;
        try {
            fileCreateTempFile = File.createTempFile("temp", ".pdf", context.getCacheDir());
        } catch (IOException e) {
            Log.e(LOGTAG, "Could not make a file in the cache dir: ", e);
            fileCreateTempFile = null;
        }
        byte[] bArr = new byte[8192];
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(fileCreateTempFile));
            while (true) {
                try {
                    int i = inputStream.read(bArr);
                    if (i == -1) {
                        break;
                    }
                    bufferedOutputStream.write(bArr, 0, i);
                    return fileCreateTempFile;
                } catch (Throwable th) {
                    try {
                        bufferedOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
                Log.e(LOGTAG, "Writing temporary PDF file failed: ", e);
            }
            bufferedOutputStream.close();
        } catch (IOException e2) {
            Log.e(LOGTAG, "Writing temporary PDF file failed: ", e2);
        }
        return fileCreateTempFile;
    }

    private GeckoResult<File> pdfInputStreamToFile(final InputStream inputStream, final Context context) {
        final GeckoResult<File> geckoResult = new GeckoResult<>();
        ThreadUtils.postToBackgroundThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                geckoResult.complete(GeckoViewPrintDocumentAdapter.makeTempPdfFile(inputStream, context));
            }
        });
        return geckoResult;
    }

    @Override // android.print.PrintDocumentAdapter
    public void onLayout(PrintAttributes printAttributes, PrintAttributes printAttributes2, CancellationSignal cancellationSignal, PrintDocumentAdapter.LayoutResultCallback layoutResultCallback, Bundle bundle) {
        if (cancellationSignal.isCanceled()) {
            layoutResultCallback.onLayoutCancelled();
        } else {
            layoutResultCallback.onLayoutFinished(new PrintDocumentInfo.Builder(this.mPrintName).setContentType(0).build(), true);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v1, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v4 */
    private void onWritePdf(File file, ParcelFileDescriptor parcelFileDescriptor, PrintDocumentAdapter.WriteResultCallback writeResultCallback) throws Throwable {
        ?? r7;
        FileOutputStream fileOutputStream;
        FileInputStream fileInputStream;
        FileInputStream fileInputStream2 = null;
        try {
            try {
                try {
                    fileInputStream = new FileInputStream(file);
                    try {
                        fileOutputStream = new FileOutputStream(parcelFileDescriptor.getFileDescriptor());
                        try {
                            byte[] bArr = new byte[8192];
                            while (true) {
                                int i = fileInputStream.read(bArr);
                                if (i > 0) {
                                    fileOutputStream.write(bArr, 0, i);
                                } else {
                                    writeResultCallback.onWriteFinished(new PageRange[]{PageRange.ALL_PAGES});
                                    fileInputStream.close();
                                    fileOutputStream.close();
                                    return;
                                }
                            }
                        } catch (Exception e) {
                            e = e;
                            Log.e(LOGTAG, "Could not complete onWrite for printing: ", e);
                            writeResultCallback.onWriteFailed(null);
                            fileInputStream.close();
                            fileOutputStream.close();
                        }
                    } catch (Exception e2) {
                        e = e2;
                        fileOutputStream = null;
                    } catch (Throwable th) {
                        th = th;
                        file = null;
                        fileInputStream2 = fileInputStream;
                        r7 = file;
                        try {
                            fileInputStream2.close();
                            r7.close();
                        } catch (Exception e3) {
                            Log.e(LOGTAG, "Could not close i/o stream: ", e3);
                        }
                        throw th;
                    }
                } catch (Exception e4) {
                    Log.e(LOGTAG, "Could not close i/o stream: ", e4);
                }
            } catch (Exception e5) {
                e = e5;
                fileOutputStream = null;
                fileInputStream = null;
            } catch (Throwable th2) {
                th = th2;
                r7 = 0;
                fileInputStream2.close();
                r7.close();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    @Override // android.print.PrintDocumentAdapter
    public void onWrite(PageRange[] pageRangeArr, final ParcelFileDescriptor parcelFileDescriptor, CancellationSignal cancellationSignal, final PrintDocumentAdapter.WriteResultCallback writeResultCallback) {
        ThreadUtils.postToBackgroundThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.lambda$onWrite$2(parcelFileDescriptor, writeResultCallback);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onWrite$2(final ParcelFileDescriptor parcelFileDescriptor, final PrintDocumentAdapter.WriteResultCallback writeResultCallback) throws Throwable {
        GeckoResult<File> geckoResult = this.mGeneratedPdfFile;
        if (geckoResult != null) {
            geckoResult.then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                public final GeckoResult onValue(Object obj) {
                    return this.f$0.lambda$onWrite$1(parcelFileDescriptor, writeResultCallback, (File) obj);
                }
            });
        } else {
            onWritePdf(this.mPdfFile, parcelFileDescriptor, writeResultCallback);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ GeckoResult lambda$onWrite$1(ParcelFileDescriptor parcelFileDescriptor, PrintDocumentAdapter.WriteResultCallback writeResultCallback, File file) throws Throwable {
        if (this.mPrintName == PRINT_NAME_DEFAULT) {
            this.mPrintName = file.getName();
        }
        onWritePdf(file, parcelFileDescriptor, writeResultCallback);
        return null;
    }

    @Override // android.print.PrintDocumentAdapter
    public void onFinish() {
        try {
            if (this.mDoDeleteTmpPdf.booleanValue()) {
                File file = this.mPdfFile;
                if (file != null) {
                    file.delete();
                }
                GeckoResult<File> geckoResult = this.mGeneratedPdfFile;
                if (geckoResult != null) {
                    geckoResult.then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2
                        @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                        public final GeckoResult onValue(Object obj) {
                            return GeckoViewPrintDocumentAdapter.lambda$onFinish$3((File) obj);
                        }
                    });
                }
            }
        } catch (NullPointerException unused) {
        }
        GeckoResult<Boolean> geckoResult2 = this.mPrintDialogFinish;
        if (geckoResult2 != null) {
            geckoResult2.complete(true);
        }
    }

    static /* synthetic */ GeckoResult lambda$onFinish$3(File file) throws Throwable {
        file.delete();
        return null;
    }
}
