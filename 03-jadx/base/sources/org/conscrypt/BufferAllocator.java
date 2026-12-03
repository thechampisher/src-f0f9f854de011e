package org.conscrypt;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes9.dex */
public abstract class BufferAllocator {
    private static final BufferAllocator UNPOOLED = new BufferAllocator() { // from class: org.conscrypt.BufferAllocator.1
        @Override // org.conscrypt.BufferAllocator
        public AllocatedBuffer allocateDirectBuffer(int i) {
            return AllocatedBuffer.wrap(ByteBuffer.allocateDirect(i));
        }

        @Override // org.conscrypt.BufferAllocator
        public AllocatedBuffer allocateHeapBuffer(int i) {
            return AllocatedBuffer.wrap(ByteBuffer.allocate(i));
        }
    };

    public abstract AllocatedBuffer allocateDirectBuffer(int i);

    public static BufferAllocator unpooled() {
        return UNPOOLED;
    }

    public AllocatedBuffer allocateHeapBuffer(int i) {
        throw new UnsupportedOperationException("Heap buffer allocation is not supported");
    }
}
