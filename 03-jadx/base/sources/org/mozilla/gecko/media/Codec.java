package org.mozilla.gecko.media;

import android.media.MediaCodec;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import android.view.Surface;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Queue;
import org.mozilla.gecko.gfx.GeckoSurface;

/* JADX INFO: loaded from: classes8.dex */
final class Codec extends ICodec.Stub implements IBinder.DeathRecipient {
    private static final boolean DEBUG = false;
    private static final String LOGTAG = "GeckoRemoteCodec";
    public static final String SW_CODEC_PREFIX = "OMX.google.";
    private volatile ICodecCallbacks mCallbacks;
    private AsyncCodec mCodec;
    private InputProcessor mInputProcessor;
    private volatile boolean mIsAdaptivePlaybackSupported = false;
    private volatile boolean mIsHardwareAccelerated = false;
    private boolean mIsTunneledPlaybackSupported = false;
    private OutputProcessor mOutputProcessor;
    private SamplePool mSamplePool;
    private long mSession;
    private GeckoSurface mSurface;

    public enum Error {
        DECODE,
        FATAL
    }

    Codec() {
    }

    private final class Callbacks implements AsyncCodec.Callbacks {
        private Callbacks() {
        }

        @Override // org.mozilla.gecko.media.AsyncCodec.Callbacks
        public void onInputBufferAvailable(AsyncCodec asyncCodec, int i) {
            Codec.this.mInputProcessor.onBuffer(i);
        }

        @Override // org.mozilla.gecko.media.AsyncCodec.Callbacks
        public void onOutputBufferAvailable(AsyncCodec asyncCodec, int i, MediaCodec.BufferInfo bufferInfo) {
            Codec.this.mOutputProcessor.onBuffer(i, bufferInfo);
        }

        @Override // org.mozilla.gecko.media.AsyncCodec.Callbacks
        public void onError(AsyncCodec asyncCodec, int i) {
            Codec.this.reportError(Error.FATAL, new Exception("codec error:" + i));
        }

        @Override // org.mozilla.gecko.media.AsyncCodec.Callbacks
        public void onOutputFormatChanged(AsyncCodec asyncCodec, MediaFormat mediaFormat) {
            Codec.this.mOutputProcessor.onFormatChanged(mediaFormat);
        }
    }

    private static final class Input {
        public boolean reported;
        public final Sample sample;

        public Input(Sample sample) {
            this.sample = sample;
        }
    }

    private final class InputProcessor {
        private Queue<Integer> mAvailableInputBuffers;
        private Queue<Sample> mDequeuedSamples;
        private boolean mHasInputCapacitySet;
        private Queue<Input> mInputSamples;
        private boolean mStopped;

        private InputProcessor() {
            this.mAvailableInputBuffers = new LinkedList();
            this.mDequeuedSamples = new LinkedList();
            this.mInputSamples = new LinkedList();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized Sample onAllocate(int i) {
            Sample sampleObtainInput;
            sampleObtainInput = Codec.this.mSamplePool.obtainInput(i);
            sampleObtainInput.session = Codec.this.mSession;
            this.mDequeuedSamples.add(sampleObtainInput);
            return sampleObtainInput;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void onSample(Sample sample) {
            try {
                if (sample == null) {
                    Codec.this.mSamplePool.recycleInput(this.mDequeuedSamples.remove());
                    Log.w(Codec.LOGTAG, "WARN: empty input sample");
                } else {
                    if (sample.isEOS()) {
                        queueSample(sample);
                        return;
                    }
                    if (sample.session >= Codec.this.mSession) {
                        Sample sampleRemove = this.mDequeuedSamples.remove();
                        sampleRemove.setBufferInfo(sample.info);
                        sampleRemove.setCryptoInfo(sample.cryptoInfo);
                        queueSample(sampleRemove);
                    }
                    sample.dispose();
                }
            } catch (Throwable th) {
                throw th;
            }
        }

        private void queueSample(Sample sample) {
            if (!this.mInputSamples.offer(new Input(sample))) {
                Codec.this.reportError(Error.FATAL, new Exception("FAIL: input sample queue is full"));
                return;
            }
            try {
                feedSampleToBuffer();
            } catch (Exception e) {
                Codec.this.reportError(Error.FATAL, e);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void onBuffer(int i) {
            int iCapacity;
            if (!this.mStopped && isValidBuffer(i)) {
                if (!this.mHasInputCapacitySet && (iCapacity = Codec.this.mCodec.getInputBuffer(i).capacity()) > 0) {
                    Codec.this.mSamplePool.setInputBufferSize(iCapacity);
                    this.mHasInputCapacitySet = true;
                }
                if (this.mAvailableInputBuffers.offer(Integer.valueOf(i))) {
                    feedSampleToBuffer();
                } else {
                    Codec.this.reportError(Error.FATAL, new Exception("FAIL: input buffer queue is full"));
                }
            }
        }

        private boolean isValidBuffer(int i) {
            try {
                return Codec.this.mCodec.getInputBuffer(i) != null;
            } catch (IllegalStateException unused) {
            }
        }

        private void feedSampleToBuffer() {
            while (!this.mAvailableInputBuffers.isEmpty() && !this.mInputSamples.isEmpty()) {
                int iIntValue = this.mAvailableInputBuffers.poll().intValue();
                if (isValidBuffer(iIntValue)) {
                    Sample sample = this.mInputSamples.poll().sample;
                    long j = sample.info.presentationTimeUs;
                    int i = sample.info.flags;
                    MediaCodec.CryptoInfo cryptoInfo = sample.cryptoInfo;
                    int i2 = 0;
                    if (!sample.isEOS() && sample.bufferId != -1) {
                        int i3 = sample.info.size;
                        try {
                            Codec.this.mSamplePool.getInputBuffer(sample.bufferId).writeToByteBuffer(Codec.this.mCodec.getInputBuffer(iIntValue), sample.info.offset, i3);
                            i2 = i3;
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                        Codec.this.mSamplePool.recycleInput(sample);
                    }
                    if (cryptoInfo != null && i2 > 0) {
                        try {
                            Codec.this.mCodec.queueSecureInputBuffer(iIntValue, 0, cryptoInfo, j, i);
                        } catch (RemoteException e2) {
                            e2.printStackTrace();
                        } catch (Exception e3) {
                            Codec.this.reportError(Error.FATAL, e3);
                            return;
                        }
                    } else {
                        Codec.this.mCodec.queueInputBuffer(iIntValue, 0, i2, j, i);
                    }
                    Codec.this.mCallbacks.onInputQueued(j);
                }
            }
            reportPendingInputs();
        }

        private void reportPendingInputs() {
            try {
                for (Input input : this.mInputSamples) {
                    if (!input.reported) {
                        input.reported = true;
                        Codec.this.mCallbacks.onInputPending(input.sample.info.presentationTimeUs);
                    }
                }
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }

        private synchronized void reset() {
            for (Input input : this.mInputSamples) {
                if (!input.sample.isEOS()) {
                    Codec.this.mSamplePool.recycleInput(input.sample);
                }
            }
            this.mInputSamples.clear();
            Iterator<Sample> it = this.mDequeuedSamples.iterator();
            while (it.hasNext()) {
                Codec.this.mSamplePool.recycleInput(it.next());
            }
            this.mDequeuedSamples.clear();
            this.mAvailableInputBuffers.clear();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void start() {
            if (this.mStopped) {
                this.mStopped = false;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void stop() {
            if (this.mStopped) {
                return;
            }
            this.mStopped = true;
            reset();
        }
    }

    private static final class Output {
        public final int index;
        public final Sample sample;

        public Output(Sample sample, int i) {
            this.sample = sample;
            this.index = i;
        }
    }

    private class OutputProcessor {
        private boolean mHasOutputCapacitySet;
        private final boolean mRenderToSurface;
        private Queue<Output> mSentOutputs;
        private boolean mStopped;

        private OutputProcessor(boolean z) {
            this.mSentOutputs = new LinkedList();
            this.mRenderToSurface = z;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void onBuffer(int i, MediaCodec.BufferInfo bufferInfo) {
            if (this.mStopped || !isValidBuffer(i)) {
                return;
            }
            try {
                Sample sampleObtainOutputSample = obtainOutputSample(i, bufferInfo);
                this.mSentOutputs.add(new Output(sampleObtainOutputSample, i));
                sampleObtainOutputSample.session = Codec.this.mSession;
                Codec.this.mCallbacks.onOutput(sampleObtainOutputSample);
            } catch (Exception e) {
                e.printStackTrace();
                Codec.this.mCodec.releaseOutputBuffer(i, false);
            }
            int i2 = bufferInfo.flags;
        }

        private boolean isValidBuffer(int i) {
            try {
                return Codec.this.mCodec.getOutputBuffer(i) != null || this.mRenderToSurface;
            } catch (IllegalStateException unused) {
                return false;
            }
        }

        private Sample obtainOutputSample(int i, MediaCodec.BufferInfo bufferInfo) {
            int iCapacity;
            Sample sampleObtainOutput = Codec.this.mSamplePool.obtainOutput(bufferInfo);
            if (!this.mRenderToSurface) {
                ByteBuffer outputBuffer = Codec.this.mCodec.getOutputBuffer(i);
                if (!this.mHasOutputCapacitySet && (iCapacity = outputBuffer.capacity()) > 0) {
                    Codec.this.mSamplePool.setOutputBufferSize(iCapacity);
                    this.mHasOutputCapacitySet = true;
                }
                if (bufferInfo.size > 0) {
                    try {
                        Codec.this.mSamplePool.getOutputBuffer(sampleObtainOutput.bufferId).readFromByteBuffer(outputBuffer, bufferInfo.offset, bufferInfo.size);
                        return sampleObtainOutput;
                    } catch (IOException e) {
                        Log.e(Codec.LOGTAG, "Fail to read output buffer:" + e.getMessage());
                    }
                }
            }
            return sampleObtainOutput;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void onRelease(Sample sample, boolean z) {
            Output outputPoll = this.mSentOutputs.poll();
            if (outputPoll != null) {
                Codec.this.mCodec.releaseOutputBuffer(outputPoll.index, z);
                Codec.this.mSamplePool.recycleOutput(outputPoll.sample);
            }
            sample.dispose();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void onFormatChanged(MediaFormat mediaFormat) {
            if (this.mStopped) {
                return;
            }
            try {
                Codec.this.mCallbacks.onOutputFormatChanged(new FormatParam(mediaFormat));
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }

        private synchronized void reset() {
            for (Output output : this.mSentOutputs) {
                Codec.this.mCodec.releaseOutputBuffer(output.index, false);
                Codec.this.mSamplePool.recycleOutput(output.sample);
            }
            this.mSentOutputs.clear();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void start() {
            if (this.mStopped) {
                this.mStopped = false;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void stop() {
            if (this.mStopped) {
                return;
            }
            this.mStopped = true;
            reset();
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void setCallbacks(ICodecCallbacks iCodecCallbacks) throws RemoteException {
        this.mCallbacks = iCodecCallbacks;
        iCodecCallbacks.asBinder().linkToDeath(this, 0);
    }

    @Override // android.os.IBinder.DeathRecipient
    public synchronized void binderDied() {
        Log.e(LOGTAG, "Callbacks is dead");
        try {
            release();
        } catch (RemoteException unused) {
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized boolean configure(FormatParam formatParam, GeckoSurface geckoSurface, int i, String str) throws Throwable {
        Throwable th;
        MediaFormat inputFormat;
        try {
            try {
                try {
                    if (this.mCallbacks == null) {
                        Log.e(LOGTAG, "FAIL: callbacks must be set before calling configure()");
                        return false;
                    }
                    AsyncCodec asyncCodec = this.mCodec;
                    if (asyncCodec != null) {
                        asyncCodec.release();
                    }
                    MediaFormat mediaFormatAsFormat = formatParam.asFormat();
                    String string = mediaFormatAsFormat.getString("mime");
                    if (string != null && !string.isEmpty()) {
                        for (String str2 : findMatchingCodecNames(mediaFormatAsFormat, i == 1)) {
                            AsyncCodec asyncCodecConfigureCodec = configureCodec(str2, mediaFormatAsFormat, geckoSurface != null ? geckoSurface.getSurface() : null, i, str);
                            if (asyncCodecConfigureCodec == null) {
                                Log.w(LOGTAG, "unable to configure " + str2 + ". Try next.");
                                i = i;
                                str = str;
                            } else {
                                this.mIsHardwareAccelerated = !str2.startsWith(SW_CODEC_PREFIX);
                                this.mCodec = asyncCodecConfigureCodec;
                                if (i == 1 && mediaFormatAsFormat.containsKey("width") && (inputFormat = this.mCodec.getInputFormat()) != null) {
                                    if (inputFormat.containsKey("stride")) {
                                        mediaFormatAsFormat.setInteger("stride", inputFormat.getInteger("stride"));
                                    }
                                    if (inputFormat.containsKey("slice-height")) {
                                        mediaFormatAsFormat.setInteger("slice-height", inputFormat.getInteger("slice-height"));
                                    }
                                }
                                this.mInputProcessor = new InputProcessor();
                                boolean z = geckoSurface != null;
                                this.mOutputProcessor = new OutputProcessor(z);
                                this.mSamplePool = new SamplePool(str2, z);
                                if (z) {
                                    this.mIsTunneledPlaybackSupported = this.mCodec.isTunneledPlaybackSupported(string);
                                    this.mSurface = geckoSurface;
                                }
                                return true;
                            }
                        }
                        return false;
                    }
                    Log.e(LOGTAG, "invalid MIME type: " + string);
                    return false;
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Throwable th3) {
                th = th3;
                th = th;
            }
        } catch (Throwable th4) {
            th = th4;
        }
        throw th;
    }

    private List<String> findMatchingCodecNames(MediaFormat mediaFormat, boolean z) {
        MediaCodecInfo.VideoCapabilities videoCapabilities;
        String string = mediaFormat.getString("mime");
        int integer = mediaFormat.containsKey("width") ? mediaFormat.getInteger("width") : 0;
        int integer2 = mediaFormat.containsKey("height") ? mediaFormat.getInteger("height") : 0;
        ArrayList arrayList = new ArrayList();
        try {
            int codecCount = MediaCodecList.getCodecCount();
            for (int i = 0; i < codecCount; i++) {
                MediaCodecInfo codecInfoAt = MediaCodecList.getCodecInfoAt(i);
                if (codecInfoAt.isEncoder() != (!z)) {
                    for (String str : codecInfoAt.getSupportedTypes()) {
                        if (str.equalsIgnoreCase(string)) {
                            String name = codecInfoAt.getName();
                            if (!z || integer <= 0 || integer2 <= 0 || (videoCapabilities = codecInfoAt.getCapabilitiesForType(string).getVideoCapabilities()) == null || videoCapabilities.isSizeSupported(integer, integer2)) {
                                arrayList.add(name);
                            }
                        }
                    }
                }
            }
            return arrayList;
        } catch (RuntimeException e) {
            Log.e(LOGTAG, "Failed retrieving codec count finding matching codec names", e);
            return arrayList;
        }
    }

    private AsyncCodec configureCodec(String str, MediaFormat mediaFormat, Surface surface, int i, String str2) {
        try {
            AsyncCodec asyncCodecCreate = AsyncCodecFactory.create(str);
            asyncCodecCreate.setCallbacks(new Callbacks(), null);
            MediaCrypto mediaCrypto = RemoteMediaDrmBridgeStub.getMediaCrypto(str2);
            if (surface != null) {
                setupAdaptivePlayback(asyncCodecCreate, mediaFormat);
            }
            asyncCodecCreate.configure(mediaFormat, surface, mediaCrypto, i);
            return asyncCodecCreate;
        } catch (Exception e) {
            Log.e(LOGTAG, "codec creation error", e);
            return null;
        }
    }

    private void setupAdaptivePlayback(AsyncCodec asyncCodec, MediaFormat mediaFormat) {
        this.mIsAdaptivePlaybackSupported = asyncCodec.isAdaptivePlaybackSupported(mediaFormat.getString("mime"));
        if (this.mIsAdaptivePlaybackSupported) {
            mediaFormat.setInteger("max-width", 1920);
            mediaFormat.setInteger("max-height", 1080);
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized boolean isAdaptivePlaybackSupported() {
        return this.mIsAdaptivePlaybackSupported;
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized boolean isHardwareAccelerated() {
        return this.mIsHardwareAccelerated;
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized boolean isTunneledPlaybackSupported() {
        return this.mIsTunneledPlaybackSupported;
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void start() throws RemoteException {
        this.mInputProcessor.start();
        this.mOutputProcessor.start();
        try {
            this.mCodec.start();
        } catch (Exception e) {
            reportError(Error.FATAL, e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reportError(Error error, Exception exc) {
        if (exc != null) {
            exc.printStackTrace();
        }
        try {
            this.mCallbacks.onError(error == Error.FATAL);
        } catch (RemoteException e) {
            e.printStackTrace();
        } catch (NullPointerException unused) {
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void stop() throws RemoteException {
        try {
            this.mInputProcessor.stop();
            this.mOutputProcessor.stop();
            this.mCodec.stop();
        } catch (Exception e) {
            reportError(Error.FATAL, e);
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void flush() throws RemoteException {
        try {
            this.mInputProcessor.stop();
            this.mOutputProcessor.stop();
            this.mCodec.flush();
            this.mInputProcessor.start();
            this.mOutputProcessor.start();
            this.mCodec.resumeReceivingInputs();
            this.mSession++;
        } catch (Exception e) {
            reportError(Error.FATAL, e);
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized Sample dequeueInput(int i) throws RemoteException {
        try {
        } catch (Exception e) {
            throw new RemoteException(e.getMessage());
        }
        return this.mInputProcessor.onAllocate(i);
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized SampleBuffer getInputBuffer(int i) {
        SamplePool samplePool = this.mSamplePool;
        if (samplePool == null) {
            return null;
        }
        return samplePool.getInputBuffer(i);
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized SampleBuffer getOutputBuffer(int i) {
        SamplePool samplePool = this.mSamplePool;
        if (samplePool == null) {
            return null;
        }
        return samplePool.getOutputBuffer(i);
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void queueInput(Sample sample) throws RemoteException {
        try {
            this.mInputProcessor.onSample(sample);
        } catch (Exception e) {
            throw new RemoteException(e.getMessage());
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void setBitrate(int i) {
        try {
            this.mCodec.setBitrate(i);
        } catch (Exception e) {
            reportError(Error.FATAL, e);
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void releaseOutput(Sample sample, boolean z) {
        try {
            this.mOutputProcessor.onRelease(sample, z);
        } catch (Exception e) {
            reportError(Error.FATAL, e);
        }
    }

    @Override // org.mozilla.gecko.media.ICodec
    public synchronized void release() throws RemoteException {
        try {
            this.mInputProcessor.stop();
            this.mOutputProcessor.stop();
            this.mCodec.release();
        } catch (Exception e) {
            reportError(Error.FATAL, e);
        }
        this.mCodec = null;
        this.mSamplePool.reset();
        this.mSamplePool = null;
        this.mCallbacks.asBinder().unlinkToDeath(this, 0);
        this.mCallbacks = null;
        GeckoSurface geckoSurface = this.mSurface;
        if (geckoSurface != null) {
            geckoSurface.release();
            this.mSurface = null;
        }
    }
}
