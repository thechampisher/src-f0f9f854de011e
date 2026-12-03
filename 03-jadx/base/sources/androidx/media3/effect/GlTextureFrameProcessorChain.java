package androidx.media3.effect;

import android.content.Context;
import androidx.media3.common.Effect;
import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.ThrowingRunnable;
import androidx.media3.common.util.Util;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.Iterables;
import com.google.common.util.concurrent.ListeningExecutorService;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class GlTextureFrameProcessorChain implements GlTextureFrameConsumer {
    private final Context context;
    private final GlTextureFrameConsumer downstreamFrameConsumer;
    private final String effectKey;
    private final Consumer<VideoFrameProcessingException> errorConsumer;
    private GlTextureFrameConsumer firstGlTextureFrameConsumer;
    private final ListeningExecutorService glExecutorService;
    private final GlObjectsProvider glObjectsProvider;
    private final List<GlTextureFrameConsumer.GlTextureFrameProcessor> effectProcessorChain = new ArrayList();
    private final List<Effect> currentEffects = new ArrayList();

    public GlTextureFrameProcessorChain(Context context, GlObjectsProvider glObjectsProvider, ListeningExecutorService listeningExecutorService, Consumer<VideoFrameProcessingException> consumer, GlTextureFrameConsumer glTextureFrameConsumer, String str) {
        this.context = context;
        this.glObjectsProvider = glObjectsProvider;
        this.glExecutorService = listeningExecutorService;
        this.errorConsumer = consumer;
        this.downstreamFrameConsumer = glTextureFrameConsumer;
        this.effectKey = str;
        this.firstGlTextureFrameConsumer = glTextureFrameConsumer;
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer
    public boolean queue(GlTextureFrame glTextureFrame, Executor executor, Runnable runnable) throws Throwable {
        configure(extractEffects(glTextureFrame));
        return this.firstGlTextureFrameConsumer.queue(glTextureFrame, executor, runnable);
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer
    public void signalEndOfStream() {
        this.firstGlTextureFrameConsumer.signalEndOfStream();
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer, java.lang.AutoCloseable
    public void close() throws VideoFrameProcessingException {
        this.currentEffects.clear();
        closeAllProcessors();
    }

    /* JADX WARN: Code duplicated, block: B:28:0x005d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private void configure(List<Effect> list) throws Throwable {
        if (this.currentEffects.equals(list)) {
            return;
        }
        closeAllProcessors();
        this.currentEffects.clear();
        ArrayList arrayList = new ArrayList();
        int i = 0;
        for (int i2 = 0; i2 < list.size(); i2++) {
            Effect effect = list.get(i2);
            Preconditions.checkArgument(effect instanceof GlEffect, Util.formatInvariant("%s supports only GlEffects", getClass().getSimpleName()));
            try {
                arrayList.add(new GlShaderProgramAdapter(((GlEffect) effect).toGlShaderProgram(this.context, false), this.glObjectsProvider, this.glExecutorService, this.errorConsumer));
            } catch (VideoFrameProcessingException e) {
                e = e;
                while (i < arrayList.size()) {
                    try {
                        ((GlTextureFrameConsumer.GlTextureFrameProcessor) arrayList.get(i)).close();
                    } catch (VideoFrameProcessingException | RuntimeException unused) {
                    }
                    i++;
                }
                throw e;
            } catch (RuntimeException e2) {
                e = e2;
                while (i < arrayList.size()) {
                    ((GlTextureFrameConsumer.GlTextureFrameProcessor) arrayList.get(i)).close();
                    i++;
                }
                throw e;
            }
        }
        while (i < arrayList.size() - 1) {
            GlTextureFrameConsumer.GlTextureFrameProcessor glTextureFrameProcessor = (GlTextureFrameConsumer.GlTextureFrameProcessor) arrayList.get(i);
            i++;
            glTextureFrameProcessor.setOutput((GlTextureFrameConsumer) arrayList.get(i));
        }
        if (!arrayList.isEmpty()) {
            ((GlTextureFrameConsumer.GlTextureFrameProcessor) Iterables.getLast(arrayList)).setOutput(this.downstreamFrameConsumer);
        }
        this.firstGlTextureFrameConsumer = (GlTextureFrameConsumer) Iterables.getFirst(arrayList, this.downstreamFrameConsumer);
        this.effectProcessorChain.clear();
        this.effectProcessorChain.addAll(arrayList);
        this.currentEffects.addAll(list);
    }

    private ImmutableList<Effect> extractEffects(GlTextureFrame glTextureFrame) {
        if (!glTextureFrame.getMetadata().containsKey(this.effectKey)) {
            return ImmutableList.of();
        }
        return (ImmutableList) Preconditions.checkNotNull(glTextureFrame.getMetadata().get(this.effectKey));
    }

    private void closeAllProcessors() throws VideoFrameProcessingException {
        ThrowingRunnable[] throwingRunnableArr = new ThrowingRunnable[this.effectProcessorChain.size()];
        for (int i = 0; i < this.effectProcessorChain.size(); i++) {
            final GlTextureFrameConsumer.GlTextureFrameProcessor glTextureFrameProcessor = this.effectProcessorChain.get(i);
            Objects.requireNonNull(glTextureFrameProcessor);
            throwingRunnableArr[i] = new ThrowingRunnable() { // from class: androidx.media3.effect.GlTextureFrameProcessorChain$$ExternalSyntheticLambda0
                @Override // androidx.media3.common.util.ThrowingRunnable
                public final void run() throws VideoFrameProcessingException {
                    glTextureFrameProcessor.close();
                }
            };
        }
        this.effectProcessorChain.clear();
        FrameProcessorUtils.runAllAndAccumulateExceptions(throwingRunnableArr);
    }
}
