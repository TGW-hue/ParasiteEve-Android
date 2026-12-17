package com.tgw.parasiteeve;

import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Small native Android design system owned by TGW; game code remains untouched. */
final class TgwUi {
    static final int NAVY = Color.rgb(0, 18, 48);
    static final int PANEL = Color.rgb(9, 36, 76);
    static final int BLUE = Color.rgb(4, 56, 135);
    static final int CYAN = Color.rgb(90, 190, 255);
    static final int WHITE = Color.rgb(250, 252, 255);
    static final int MUTED = Color.rgb(174, 194, 220);

    private TgwUi() {}

    static int dp(android.content.Context context, float value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    static LinearLayout column(android.content.Context context) {
        LinearLayout view = new LinearLayout(context);
        view.setOrientation(LinearLayout.VERTICAL);
        return view;
    }

    static TextView text(android.content.Context context, String value, float size, int color, boolean bold) {
        TextView view = new TextView(context);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        if (bold) view.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        return view;
    }

    static GradientDrawable rounded(int color, int radiusDp, int strokeColor) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(radiusDp);
        if (strokeColor != Color.TRANSPARENT) shape.setStroke(1, strokeColor);
        return shape;
    }

    static Button actionButton(android.content.Context context, String label, boolean primary) {
        Button button = new Button(context);
        button.setText(label);
        button.setAllCaps(false);
        button.setTextSize(15);
        button.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        button.setTextColor(WHITE);
        button.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        button.setPadding(dp(context, 18), 0, dp(context, 18), 0);
        button.setBackground(rounded(primary ? BLUE : PANEL, dp(context, 14), primary ? CYAN : 0x553C75B5));
        button.setMinHeight(dp(context, 54));
        button.setStateListAnimator(null);
        return button;
    }

    static void addAction(LinearLayout parent, Button button, android.content.Context context) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(context, 54));
        params.topMargin = dp(context, 10);
        parent.addView(button, params);
    }

    static View accentLine(android.content.Context context) {
        View line = new View(context);
        line.setBackgroundColor(CYAN);
        return line;
    }
}
