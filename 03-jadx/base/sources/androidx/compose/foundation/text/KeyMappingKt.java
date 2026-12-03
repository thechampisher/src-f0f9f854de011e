package androidx.compose.foundation.text;

import android.view.KeyEvent;
import androidx.compose.ui.input.key.Key;
import androidx.compose.ui.input.key.KeyEvent_androidKt;
import kotlin.Metadata;

/* JADX INFO: compiled from: KeyMapping.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a\u0017\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0000¢\u0006\u0004\b\u0004\u0010\u0005\"\u0014\u0010\u0006\u001a\u00020\u0001X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\b¨\u0006\t"}, d2 = {"commonKeyMapping", "Landroidx/compose/foundation/text/KeyMapping;", "systemShortcutModifiers", "Landroidx/compose/foundation/text/KeyModifiers;", "commonKeyMapping-VSD1kLU", "(I)Landroidx/compose/foundation/text/KeyMapping;", "defaultKeyMapping", "getDefaultKeyMapping", "()Landroidx/compose/foundation/text/KeyMapping;", "foundation"}, k = 2, mv = {2, 1, 0}, xi = 48)
public final class KeyMappingKt {
    private static final KeyMapping defaultKeyMapping;

    /* JADX INFO: renamed from: commonKeyMapping-VSD1kLU, reason: not valid java name */
    public static final KeyMapping m1754commonKeyMappingVSD1kLU(final int i) {
        return new KeyMapping() { // from class: androidx.compose.foundation.text.KeyMappingKt$commonKeyMapping$1
            @Override // androidx.compose.foundation.text.KeyMapping
            /* JADX INFO: renamed from: map-ZmokQxo */
            public KeyCommand mo1753mapZmokQxo(KeyEvent event) {
                int iM1798getModifiersZmokQxo = KeyModifiersKt.m1798getModifiersZmokQxo(event);
                if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.m1773plus1uj4btU(i, KeyModifiers.INSTANCE.m1796getShiftAuQ4EfA()))) {
                    if (Key.m6919equalsimpl0(KeyEvent_androidKt.m7239getKeyZmokQxo(event), Key.INSTANCE.m7217getZEK5gGoQ())) {
                        return KeyCommand.REDO;
                    }
                    return null;
                }
                if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, i)) {
                    long jM7239getKeyZmokQxo = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m6974getCEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7038getInsertEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7105getNumPadInsertEK5gGoQ())) {
                        return KeyCommand.COPY;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7206getVEK5gGoQ())) {
                        return KeyCommand.PASTE;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7214getXEK5gGoQ())) {
                        return KeyCommand.CUT;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m6924getAEK5gGoQ())) {
                        return KeyCommand.SELECT_ALL;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7215getYEK5gGoQ())) {
                        return KeyCommand.REDO;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7217getZEK5gGoQ())) {
                        return KeyCommand.UNDO;
                    }
                    return null;
                }
                if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1796getShiftAuQ4EfA())) {
                    long jM7239getKeyZmokQxo2 = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6996getDirectionLeftEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7098getNumPadDirectionLeftEK5gGoQ())) {
                        return KeyCommand.SELECT_LEFT_CHAR;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6997getDirectionRightEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7099getNumPadDirectionRightEK5gGoQ())) {
                        return KeyCommand.SELECT_RIGHT_CHAR;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6998getDirectionUpEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7100getNumPadDirectionUpEK5gGoQ())) {
                        return KeyCommand.SELECT_UP;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6993getDirectionDownEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7097getNumPadDirectionDownEK5gGoQ())) {
                        return KeyCommand.SELECT_DOWN;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7119getPageUpEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7111getNumPadPageUpEK5gGoQ())) {
                        return KeyCommand.SELECT_PAGE_UP;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7118getPageDownEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7110getNumPadPageDownEK5gGoQ())) {
                        return KeyCommand.SELECT_PAGE_DOWN;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7072getMoveHomeEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7108getNumPadMoveHomeEK5gGoQ())) {
                        return KeyCommand.SELECT_LINE_START;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7071getMoveEndEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7107getNumPadMoveEndEK5gGoQ())) {
                        return KeyCommand.SELECT_LINE_END;
                    }
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7038getInsertEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7105getNumPadInsertEK5gGoQ())) {
                        return KeyCommand.PASTE;
                    }
                    return null;
                }
                if (!KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1795getNoneAuQ4EfA())) {
                    return null;
                }
                long jM7239getKeyZmokQxo3 = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6996getDirectionLeftEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7098getNumPadDirectionLeftEK5gGoQ())) {
                    return KeyCommand.LEFT_CHAR;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6997getDirectionRightEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7099getNumPadDirectionRightEK5gGoQ())) {
                    return KeyCommand.RIGHT_CHAR;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6998getDirectionUpEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7100getNumPadDirectionUpEK5gGoQ())) {
                    return KeyCommand.UP;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6993getDirectionDownEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7097getNumPadDirectionDownEK5gGoQ())) {
                    return KeyCommand.DOWN;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6992getDirectionCenterEK5gGoQ())) {
                    return KeyCommand.CENTER;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7119getPageUpEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7111getNumPadPageUpEK5gGoQ())) {
                    return KeyCommand.PAGE_UP;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7118getPageDownEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7110getNumPadPageDownEK5gGoQ())) {
                    return KeyCommand.PAGE_DOWN;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7072getMoveHomeEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7108getNumPadMoveHomeEK5gGoQ())) {
                    return KeyCommand.LINE_START;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7071getMoveEndEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7107getNumPadMoveEndEK5gGoQ())) {
                    return KeyCommand.LINE_END;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7006getEnterEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7103getNumPadEnterEK5gGoQ())) {
                    return KeyCommand.NEW_LINE;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6937getBackspaceEK5gGoQ())) {
                    return KeyCommand.DELETE_PREV_CHAR;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6991getDeleteEK5gGoQ())) {
                    return KeyCommand.DELETE_NEXT_CHAR;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7121getPasteEK5gGoQ())) {
                    return KeyCommand.PASTE;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6989getCutEK5gGoQ())) {
                    return KeyCommand.CUT;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6986getCopyEK5gGoQ())) {
                    return KeyCommand.COPY;
                }
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7167getTabEK5gGoQ())) {
                    return KeyCommand.TAB;
                }
                return null;
            }
        };
    }

    public static final KeyMapping getDefaultKeyMapping() {
        return defaultKeyMapping;
    }

    static {
        final KeyMapping keyMappingM1754commonKeyMappingVSD1kLU = m1754commonKeyMappingVSD1kLU(KeyModifiers.INSTANCE.m1790getCtrlAuQ4EfA());
        defaultKeyMapping = new KeyMapping() { // from class: androidx.compose.foundation.text.KeyMappingKt$defaultKeyMapping$1$1
            /* JADX WARN: Code duplicated, block: B:22:0x0071  */
            @Override // androidx.compose.foundation.text.KeyMapping
            /* JADX INFO: renamed from: map-ZmokQxo */
            public KeyCommand mo1753mapZmokQxo(KeyEvent event) {
                KeyCommand keyCommand;
                int iM1798getModifiersZmokQxo = KeyModifiersKt.m1798getModifiersZmokQxo(event);
                long jM7239getKeyZmokQxo = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                KeyCommand keyCommand2 = null;
                if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m6937getBackspaceEK5gGoQ())) {
                    if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1795getNoneAuQ4EfA()) || KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1796getShiftAuQ4EfA()) || KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1797getShiftMetaAuQ4EfA())) {
                        keyCommand = KeyCommand.DELETE_PREV_CHAR;
                    } else if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1790getCtrlAuQ4EfA()) || KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1793getCtrlShiftAuQ4EfA())) {
                        keyCommand = KeyCommand.DELETE_PREV_WORD;
                    } else {
                        keyCommand = null;
                    }
                } else if ((Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7006getEnterEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo, Key.INSTANCE.m7103getNumPadEnterEK5gGoQ())) && (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1795getNoneAuQ4EfA()) || KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1796getShiftAuQ4EfA()) || KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1790getCtrlAuQ4EfA()) || KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo, KeyModifiers.INSTANCE.m1793getCtrlShiftAuQ4EfA()))) {
                    keyCommand = KeyCommand.NEW_LINE;
                } else {
                    keyCommand = null;
                }
                if (keyCommand != null) {
                    return keyCommand;
                }
                int iM1798getModifiersZmokQxo2 = KeyModifiersKt.m1798getModifiersZmokQxo(event);
                if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo2, KeyModifiers.INSTANCE.m1793getCtrlShiftAuQ4EfA())) {
                    long jM7239getKeyZmokQxo2 = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6996getDirectionLeftEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7098getNumPadDirectionLeftEK5gGoQ())) {
                        keyCommand2 = KeyCommand.SELECT_LEFT_WORD;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6997getDirectionRightEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7099getNumPadDirectionRightEK5gGoQ())) {
                        keyCommand2 = KeyCommand.SELECT_RIGHT_WORD;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6998getDirectionUpEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7100getNumPadDirectionUpEK5gGoQ())) {
                        keyCommand2 = KeyCommand.SELECT_PREV_PARAGRAPH;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m6993getDirectionDownEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo2, Key.INSTANCE.m7097getNumPadDirectionDownEK5gGoQ())) {
                        keyCommand2 = KeyCommand.SELECT_NEXT_PARAGRAPH;
                    }
                } else if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo2, KeyModifiers.INSTANCE.m1790getCtrlAuQ4EfA())) {
                    long jM7239getKeyZmokQxo3 = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6996getDirectionLeftEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7098getNumPadDirectionLeftEK5gGoQ())) {
                        keyCommand2 = KeyCommand.LEFT_WORD;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6997getDirectionRightEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7099getNumPadDirectionRightEK5gGoQ())) {
                        keyCommand2 = KeyCommand.RIGHT_WORD;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6998getDirectionUpEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7100getNumPadDirectionUpEK5gGoQ())) {
                        keyCommand2 = KeyCommand.PREV_PARAGRAPH;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6993getDirectionDownEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7097getNumPadDirectionDownEK5gGoQ())) {
                        keyCommand2 = KeyCommand.NEXT_PARAGRAPH;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m7031getHEK5gGoQ())) {
                        keyCommand2 = KeyCommand.DELETE_PREV_CHAR;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6991getDeleteEK5gGoQ())) {
                        keyCommand2 = KeyCommand.DELETE_NEXT_WORD;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo3, Key.INSTANCE.m6936getBackslashEK5gGoQ())) {
                        keyCommand2 = KeyCommand.DESELECT;
                    }
                } else if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo2, KeyModifiers.INSTANCE.m1796getShiftAuQ4EfA())) {
                    long jM7239getKeyZmokQxo4 = KeyEvent_androidKt.m7239getKeyZmokQxo(event);
                    if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo4, Key.INSTANCE.m7072getMoveHomeEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo4, Key.INSTANCE.m7108getNumPadMoveHomeEK5gGoQ())) {
                        keyCommand2 = KeyCommand.SELECT_LINE_START;
                    } else if (Key.m6919equalsimpl0(jM7239getKeyZmokQxo4, Key.INSTANCE.m7071getMoveEndEK5gGoQ()) || Key.m6919equalsimpl0(jM7239getKeyZmokQxo4, Key.INSTANCE.m7107getNumPadMoveEndEK5gGoQ())) {
                        keyCommand2 = KeyCommand.SELECT_LINE_END;
                    }
                } else if (KeyModifiers.m1760equalsimpl0(iM1798getModifiersZmokQxo2, KeyModifiers.INSTANCE.m1787getAltAuQ4EfA()) && Key.m6919equalsimpl0(KeyEvent_androidKt.m7239getKeyZmokQxo(event), Key.INSTANCE.m6991getDeleteEK5gGoQ())) {
                    keyCommand2 = KeyCommand.DELETE_TO_LINE_END;
                }
                return keyCommand2 == null ? keyMappingM1754commonKeyMappingVSD1kLU.mo1753mapZmokQxo(event) : keyCommand2;
            }
        };
    }
}
