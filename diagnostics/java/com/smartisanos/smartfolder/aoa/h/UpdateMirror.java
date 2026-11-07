package com.smartisanos.smartfolder.aoa.h;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.view.View;

/** Opens the public Pgyer page when GitHub cannot be reached. */
public final class UpdateMirror implements View.OnClickListener {
    private static final String PAGE = "https://www.pgyer.com/handshaker-android";

    private final Context context;

    public UpdateMirror(Context context) {
        this.context = context;
    }

    @Override
    public void onClick(View view) {
        open(context);
    }

    public static void open(Context context) {
        if (context == null) {
            return;
        }
        Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(PAGE));
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        try {
            context.startActivity(intent);
        } catch (RuntimeException ignored) {
        }
    }
}
