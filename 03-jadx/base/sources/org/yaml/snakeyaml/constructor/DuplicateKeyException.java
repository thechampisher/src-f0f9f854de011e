package org.yaml.snakeyaml.constructor;

import org.yaml.snakeyaml.error.Mark;

/* JADX INFO: loaded from: classes8.dex */
public class DuplicateKeyException extends ConstructorException {
    protected DuplicateKeyException(Mark mark, Object obj, Mark mark2) {
        super("while constructing a mapping", mark, "found duplicate key " + obj, mark2);
    }
}
