package com.gunes.tv;

import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.fragment.app.DialogFragment;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.GlideException;
import com.bumptech.glide.load.resource.drawable.DrawableTransitionOptions;
import com.bumptech.glide.request.RequestListener;
import com.bumptech.glide.request.target.Target;
import com.gunes.tv.databinding.DialogFullscreenPosterBinding;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PosterFullscreenDialogFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0007\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J$\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u00152\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\b\u0010\u0016\u001a\u00020\rH\u0016J\u001a\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\u00112\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\b\u0010\u0019\u001a\u00020\rH\u0002J\b\u0010\u001a\u001a\u00020\rH\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/PosterFullscreenDialogFragment;", "Landroidx/fragment/app/DialogFragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;", "posterUrl", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onStart", "onViewCreated", "view", "loadPosterImage", "onDestroyView", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PosterFullscreenDialogFragment extends DialogFragment {
    private static final String ARG_POSTER_URL = "arg_poster_url";
    private static final String ARG_TITLE = "arg_title";
    public static final String TAG = "PosterFullscreenDialog";
    private DialogFullscreenPosterBinding _binding;
    private String posterUrl;
    private String title;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: Access modifiers changed from: private */
    public final DialogFullscreenPosterBinding getBinding() {
        DialogFullscreenPosterBinding dialogFullscreenPosterBinding = this._binding;
        Intrinsics.checkNotNull(dialogFullscreenPosterBinding);
        return dialogFullscreenPosterBinding;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setStyle(0, R.style.FullScreenDialogTheme);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.posterUrl = arguments.getString(ARG_POSTER_URL);
            this.title = arguments.getString(ARG_TITLE);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = DialogFullscreenPosterBinding.inflate(inflater, container, false);
        FrameLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        Window window;
        super.onStart();
        Dialog dialog = getDialog();
        if (dialog == null || (window = dialog.getWindow()) == null) {
            return;
        }
        window.setLayout(-1, -1);
        window.setBackgroundDrawable(new ColorDrawable(0));
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        getBinding().btnClose.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.dismissAllowingStateLoss();
            }
        });
        getBinding().rootLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.dismissAllowingStateLoss();
            }
        });
        getBinding().ivFullscreenPoster.setOnSingleTapListener(new Function0() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PosterFullscreenDialogFragment.onViewCreated$lambda$2(this.f$0);
            }
        });
        getBinding().btnClose.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                PosterFullscreenDialogFragment.onViewCreated$lambda$3(view2, z);
            }
        });
        Dialog dialog = getDialog();
        if (dialog != null) {
            dialog.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$$ExternalSyntheticLambda4
                @Override // android.content.DialogInterface.OnKeyListener
                public final boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                    return PosterFullscreenDialogFragment.onViewCreated$lambda$4(this.f$0, dialogInterface, i, keyEvent);
                }
            });
        }
        getBinding().btnClose.post(new Runnable() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                PosterFullscreenDialogFragment.onViewCreated$lambda$5(this.f$0);
            }
        });
        loadPosterImage();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onViewCreated$lambda$2(PosterFullscreenDialogFragment posterFullscreenDialogFragment) {
        if (posterFullscreenDialogFragment._binding != null && posterFullscreenDialogFragment.isAdded() && posterFullscreenDialogFragment.getBinding().ivFullscreenPoster.getCurrentScale() <= 1.05f) {
            posterFullscreenDialogFragment.dismissAllowingStateLoss();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$3(View view, boolean z) {
        float f = z ? 1.15f : 1.0f;
        view.animate().scaleX(f).scaleY(f).setDuration(150L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onViewCreated$lambda$4(PosterFullscreenDialogFragment posterFullscreenDialogFragment, DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 4 && i != 111) {
            return false;
        }
        posterFullscreenDialogFragment.dismissAllowingStateLoss();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$5(PosterFullscreenDialogFragment posterFullscreenDialogFragment) {
        if (posterFullscreenDialogFragment._binding == null || !posterFullscreenDialogFragment.isAdded()) {
            return;
        }
        posterFullscreenDialogFragment.getBinding().btnClose.requestFocus();
    }

    private final void loadPosterImage() {
        String str = this.posterUrl;
        if (str != null && !StringsKt.isBlank(str)) {
            getBinding().loadingIndicator.setVisibility(0);
            Intrinsics.checkNotNull(Glide.with(this).load(this.posterUrl).transition(DrawableTransitionOptions.withCrossFade(250)).listener(new AnonymousClass1()).into(getBinding().ivFullscreenPoster));
        } else {
            getBinding().loadingIndicator.setVisibility(8);
            getBinding().ivFullscreenPoster.setImageResource(R.drawable.ic_default_logo);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PosterFullscreenDialogFragment$loadPosterImage$1, reason: invalid class name */
    /* JADX INFO: compiled from: PosterFullscreenDialogFragment.kt */
    @Metadata(d1 = {"\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001J2\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\b2\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0004H\u0016J8\u0010\f\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u00022\u0006\u0010\u0007\u001a\u00020\b2\u000e\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\n2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u000b\u001a\u00020\u0004H\u0016¨\u0006\u0010"}, d2 = {"com/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1", "Lcom/bumptech/glide/request/RequestListener;", "Landroid/graphics/drawable/Drawable;", "onLoadFailed", "", "e", "Lcom/bumptech/glide/load/engine/GlideException;", "model", "", TypedValues.AttributesType.S_TARGET, "Lcom/bumptech/glide/request/target/Target;", "isFirstResource", "onResourceReady", "resource", "dataSource", "Lcom/bumptech/glide/load/DataSource;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass1 implements RequestListener<Drawable> {
        AnonymousClass1() {
        }

        @Override // com.bumptech.glide.request.RequestListener
        public boolean onLoadFailed(GlideException e, Object model, Target<Drawable> target, boolean isFirstResource) {
            Intrinsics.checkNotNullParameter(target, "target");
            if (PosterFullscreenDialogFragment.this._binding == null) {
                return false;
            }
            PosterFullscreenDialogFragment.this.getBinding().loadingIndicator.setVisibility(8);
            PosterFullscreenDialogFragment.this.getBinding().ivFullscreenPoster.setImageResource(R.drawable.ic_default_logo);
            return false;
        }

        @Override // com.bumptech.glide.request.RequestListener
        public boolean onResourceReady(Drawable resource, Object model, Target<Drawable> target, DataSource dataSource, boolean isFirstResource) {
            Intrinsics.checkNotNullParameter(resource, "resource");
            Intrinsics.checkNotNullParameter(model, "model");
            Intrinsics.checkNotNullParameter(dataSource, "dataSource");
            if (PosterFullscreenDialogFragment.this._binding == null) {
                return false;
            }
            PosterFullscreenDialogFragment.this.getBinding().loadingIndicator.setVisibility(8);
            ZoomableImageView zoomableImageView = PosterFullscreenDialogFragment.this.getBinding().ivFullscreenPoster;
            final PosterFullscreenDialogFragment posterFullscreenDialogFragment = PosterFullscreenDialogFragment.this;
            zoomableImageView.post(new Runnable() { // from class: com.gunes.tv.PosterFullscreenDialogFragment$loadPosterImage$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PosterFullscreenDialogFragment.AnonymousClass1.onResourceReady$lambda$0(posterFullscreenDialogFragment);
                }
            });
            return false;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onResourceReady$lambda$0(PosterFullscreenDialogFragment posterFullscreenDialogFragment) {
            posterFullscreenDialogFragment.getBinding().ivFullscreenPoster.initBaseMatrix();
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
    }

    /* JADX INFO: compiled from: PosterFullscreenDialogFragment.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001c\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/gunes/tv/PosterFullscreenDialogFragment$Companion;", "", "<init>", "()V", "TAG", "", "ARG_POSTER_URL", "ARG_TITLE", "newInstance", "Lcom/gunes/tv/PosterFullscreenDialogFragment;", "posterUrl", TvContractCompat.ProgramColumns.COLUMN_TITLE, "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ PosterFullscreenDialogFragment newInstance$default(Companion companion, String str, String str2, int i, Object obj) {
            if ((i & 2) != 0) {
                str2 = null;
            }
            return companion.newInstance(str, str2);
        }

        public final PosterFullscreenDialogFragment newInstance(String posterUrl, String title) {
            PosterFullscreenDialogFragment posterFullscreenDialogFragment = new PosterFullscreenDialogFragment();
            Bundle bundle = new Bundle();
            bundle.putString(PosterFullscreenDialogFragment.ARG_POSTER_URL, posterUrl);
            bundle.putString(PosterFullscreenDialogFragment.ARG_TITLE, title);
            posterFullscreenDialogFragment.setArguments(bundle);
            return posterFullscreenDialogFragment;
        }
    }
}
