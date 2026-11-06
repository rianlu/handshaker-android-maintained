package com.smartisanos.smartfolder.aoa.h;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import java.io.InputStream;

/** Read the bitmap for the current appearance, without reusing a cached copy. */
public final class SwitchReload {
    private SwitchReload() {}

    public static Bitmap decode(Resources resources, int id) {
        InputStream in = null;
        try {
            in = resources.openRawResource(id);
            Bitmap bitmap = BitmapFactory.decodeStream(in);
            if (bitmap != null) {
                return bitmap;
            }
        } catch (Exception ignored) {
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
        }
        Drawable drawable = resources.getDrawable(id);
        if (drawable instanceof BitmapDrawable) {
            return ((BitmapDrawable) drawable).getBitmap();
        }
        return null;
    }
}
