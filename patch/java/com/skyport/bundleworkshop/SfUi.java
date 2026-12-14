package com.skyport.bundleworkshop;

import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

/**
 * "Lime Glass" shell for SF2 Bundle Workshop: Home (Open / Create), Settings (theme + language)
 * and About pages with a floating glass navbar. The original Open / Create work screens are
 * untouched; they are shown as page 3 with a back button instead of the old mode row.
 *
 * Visual layer only: every tool action still goes through the original MainActivity code.
 */
public final class SfUi {
    public static final int LIME = 0xFFDFFD3B;
    private static final int LIME_SOFT = 0xFFEBFF6A;
    private static final int INK = 0xFF0A0A0A;

    /** Where the "Check for updates" row points. Change to your release channel if needed. */
    static final String UPDATE_URL = "https://github.com/ky7ra-ai/SF-Loader/releases";

    // resource ids assigned in public.xml by apply_theme.py (keep the order in sync)
    static final int IC_EMBLEM = 0x7f010003;
    static final int IC_HOME = 0x7f010004;
    static final int IC_TUNE = 0x7f010005;
    static final int IC_INFO = 0x7f010006;
    static final int IC_FOLDER = 0x7f010007;
    static final int IC_ADD = 0x7f010008;
    static final int IC_ARROW = 0x7f010009;
    static final int IC_BOOK = 0x7f01000a;
    static final int IC_REFRESH = 0x7f01000b;
    static final int IC_PEOPLE = 0x7f01000c;
    static final int IC_CHEV = 0x7f01000d;
    static final int IC_BACK = 0x7f01000e;

    private static final int PAGE_HOME = 0;
    private static final int PAGE_SETTINGS = 1;
    private static final int PAGE_ABOUT = 2;
    private static final int PAGE_WORK = 3;

    private static int page = PAGE_HOME;

    private SfUi() {
    }

    // ------------------------------------------------------------------ theme

    /** Called from onCreate right after the original palette: applies the Lime Glass palette. */
    public static void palette(MainActivity a) {
        int pref = a.getPreferences(0).getInt("sf_theme", 0);
        boolean dark;
        if (pref == 1) {
            dark = false;
        } else if (pref == 2) {
            dark = true;
        } else {
            dark = (a.getResources().getConfiguration().uiMode & 48) != 16;
        }
        a.t0 = dark;
        a.setTheme(dark ? android.R.style.Theme_Material_NoActionBar
                : android.R.style.Theme_Material_Light_NoActionBar);
        // rounded, app-coloured AlertDialogs (styles in res/values/sf_dialog.xml)
        int overlay = a.getResources().getIdentifier(dark ? "SfOverlayDark" : "SfOverlayLight", "style", a.getPackageName());
        if (overlay != 0) {
            a.getTheme().applyStyle(overlay, true);
        }
        if (dark) {
            a.u0 = 0xFF0A0A0A;
            a.v0 = 0xFF171717;
            a.w0 = 0xFF222222;
            a.x0 = 0xFF343434;
            a.y0 = 0xFFF2F2F2;
            a.z0 = 0xFF9A9A9A;
        } else {
            a.u0 = 0xFFEDEDED;
            a.v0 = 0xFFFFFFFF;
            a.w0 = 0xFFF4F4F4;
            a.x0 = 0xFFD6D6D6;
            a.y0 = 0xFF101010;
            a.z0 = 0xFF666666;
        }
        a.A0 = LIME;
        a.B0 = INK;
        a.getWindow().setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(a.u0));
        installCrashReporter(a);
    }

    private static void chrome(MainActivity a) {
        a.getWindow().setStatusBarColor(a.u0);
        a.getWindow().setNavigationBarColor(a.u0);
        a.getWindow().getDecorView().setSystemUiVisibility(a.t0 ? 0 : 8208);
    }

    private static void applyTheme(MainActivity a, int pref) {
        a.getPreferences(0).edit().putInt("sf_theme", pref).apply();
        palette(a);
        chrome(a);
        a.f();
    }

    private static void applyLanguage(MainActivity a, int lang) {
        if (a.k || lang == a.g) {
            return;
        }
        a.g = lang;
        a.getPreferences(0).edit().putInt("lang", lang).apply();
        a.f();
    }

    private static int tint(MainActivity a) {
        return a.t0 ? LIME : 0xFF7E9400;
    }

    // ------------------------------------------------------- hooks from smali

    /** Replaces setContentView(page) at the end of MainActivity.f(). */
    public static void setContent(MainActivity a, View work) {
        showBars(a);
        if (page == PAGE_WORK) {
            a.setContentView(workShell(a, work));
        } else {
            a.setContentView(pageShell(a));
        }
    }

    /** Back key: work screen -> Home, Settings/About -> Home; Home keeps the original behaviour. */
    public static boolean onBack(MainActivity a) {
        if (immersive) {
            return true; // back during the splash does nothing
        }
        if (page == PAGE_WORK) {
            if (a.k) {
                return false;
            }
            page = PAGE_HOME;
            a.f();
            return true;
        }
        if (page != PAGE_HOME) {
            page = PAGE_HOME;
            a.setContentView(pageShell(a));
            return true;
        }
        if (!a.k) {
            confirmExit(a);
            return true;
        }
        return false;
    }

    // ---------------------------------------------------------- exit confirmation



    // ---------------------------------------------------------- crash report

    private static boolean crashHooked;

    private static java.io.File crashFile(MainActivity a) {
        return new java.io.File(a.getFilesDir(), "last_crash.txt");
    }

    /** Saves the stack trace of an uncaught exception, then lets Android handle the crash as usual. */
    private static void installCrashReporter(final MainActivity a) {
        if (crashHooked) {
            return;
        }
        crashHooked = true;
        final java.io.File f = crashFile(a);
        final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override
            public void uncaughtException(Thread th, Throwable e) {
                try {
                    java.io.StringWriter sw = new java.io.StringWriter();
                    java.io.PrintWriter pw = new java.io.PrintWriter(sw);
                    pw.println("SF2 TOOLS " + versionName(a) + " | Android " + android.os.Build.VERSION.RELEASE
                            + " (API " + android.os.Build.VERSION.SDK_INT + ") | " + android.os.Build.MANUFACTURER
                            + " " + android.os.Build.MODEL + " | thread " + th.getName());
                    e.printStackTrace(pw);
                    pw.flush();
                    java.io.FileOutputStream out = new java.io.FileOutputStream(f);
                    out.write(sw.toString().getBytes("UTF-8"));
                    out.close();
                } catch (Throwable ignored) {
                    // nothing more can be done here
                }
                if (prev != null) {
                    prev.uncaughtException(th, e);
                }
            }
        });
    }

    /** If the previous run crashed, shows the report once so it can be copied and sent to the developer. */
    private static void offerCrashReport(final MainActivity a) {
        try {
            java.io.File f = crashFile(a);
            if (!f.exists()) {
                return;
            }
            java.io.FileInputStream in = new java.io.FileInputStream(f);
            java.io.ByteArrayOutputStream buf = new java.io.ByteArrayOutputStream();
            byte[] chunk = new byte[4096];
            int n;
            while ((n = in.read(chunk)) > 0) {
                buf.write(chunk, 0, n);
            }
            in.close();
            f.delete();
            final String report = buf.toString("UTF-8");
            String shown = report.length() > 900 ? report.substring(0, 900) + "\u2026" : report;
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(a);
            b.setTitle(t(a, "The app closed unexpectedly", "Приложение неожиданно закрылось", "Aplikasi berhenti tiba-tiba"));
            b.setMessage(shown);
            b.setNegativeButton(t(a, "Close", "Закрыть", "Tutup"), null);
            b.setPositiveButton(t(a, "Copy report", "Копировать отчёт", "Salin laporan"),
                    new android.content.DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(android.content.DialogInterface d, int which) {
                            android.content.ClipboardManager cm = (android.content.ClipboardManager)
                                    a.getSystemService(android.content.Context.CLIPBOARD_SERVICE);
                            cm.setPrimaryClip(android.content.ClipData.newPlainText("SF2 TOOLS crash report", report));
                        }
                    });
            show(b);
        } catch (Throwable ignored) {
            // the report is a convenience only
        }
    }

    // ---------------------------------------------------------- frosted-glass dialogs

    /** Replacement for AlertDialog.Builder.show(): same result, but the window is frosted glass. */
    public static android.app.AlertDialog show(android.app.AlertDialog.Builder b) {
        android.app.AlertDialog d = b.create();
        glass(d.getContext(), d.getWindow());
        d.show();
        return d;
    }

    /** Replacement for AlertDialog.Builder.create(). */
    public static android.app.AlertDialog create(android.app.AlertDialog.Builder b) {
        android.app.AlertDialog d = b.create();
        glass(d.getContext(), d.getWindow());
        return d;
    }

    private static MainActivity activityOf(android.content.Context c) {
        while (c instanceof android.content.ContextWrapper) {
            if (c instanceof MainActivity) {
                return (MainActivity) c;
            }
            c = ((android.content.ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    /**
     * Translucent rounded "glass" window. On Android 12+ (when the device allows cross-window blur)
     * the content behind the card is really blurred (window background blur + blur-behind); on older
     * or restricted devices the card is simply a little more opaque.
     */
    private static void glass(android.content.Context ctx, android.view.Window w) {
        try {
            glassUnsafe(ctx, w);
        } catch (Throwable ignored) {
            // styling is cosmetic: a failure here must never take the dialog (or the app) down
        }
    }

    private static void glassUnsafe(android.content.Context ctx, android.view.Window w) {
        MainActivity a = activityOf(ctx);
        if (a == null || w == null) {
            return;
        }
        boolean blur = false;
        if (android.os.Build.VERSION.SDK_INT >= 31) {
            try {
                android.view.WindowManager wm = (android.view.WindowManager) a.getSystemService(android.content.Context.WINDOW_SERVICE);
                blur = wm.isCrossWindowBlurEnabled();
            } catch (Throwable ignored) {
                blur = false;
            }
        }
        int top, bottom, rim;
        if (a.t0) {
            top = blur ? 0xB8262824 : 0xF2262824;
            bottom = blur ? 0xB80F1405 : 0xF20F1405;
            rim = 0x40FFFFFF;
        } else {
            top = blur ? 0xCCFFFFFF : 0xF7FFFFFF;
            bottom = blur ? 0xB8F1F6DA : 0xF7F1F6DA;
            rim = 0x55FFFFFF;
        }
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{top, bottom});
        g.setCornerRadius(dp(a, 28));
        g.setStroke(dp(a, 1), rim);
        w.setBackgroundDrawable(g);
        w.setDimAmount(blur ? 0.22f : 0.5f);
        if (blur) {
            try {
                w.setBackgroundBlurRadius(dp(a, 30));
                w.addFlags(android.view.WindowManager.LayoutParams.FLAG_BLUR_BEHIND);
                android.view.WindowManager.LayoutParams lp = w.getAttributes();
                lp.setBlurBehindRadius(dp(a, 14));
                w.setAttributes(lp);
            } catch (Throwable ignored) {
                // blur is optional
            }
        }
        int width = Math.min(a.getResources().getDisplayMetrics().widthPixels - dp(a, 40), dp(a, 420));
        w.setLayout(width, android.view.WindowManager.LayoutParams.WRAP_CONTENT);
    }

    private static android.app.Dialog exitDialog;

    private static void confirmExit(final MainActivity a) {
        if (exitDialog != null && exitDialog.isShowing()) {
            return;
        }
        final android.app.Dialog d = new android.app.Dialog(a);
        d.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);

        LinearLayout card = new LinearLayout(a);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(a, 24), dp(a, 24), dp(a, 24), dp(a, 20));
        card.addView(text(a, t(a, "Exit the application?", "Выйти из приложения?", "Keluar dari aplikasi?"),
                20, a.y0, Typeface.create("sans-serif-medium", Typeface.NORMAL)));
        TextView msg = text(a, t(a, "Are you sure you want to close SF2 TOOLS?",
                "Вы действительно хотите закрыть SF2 TOOLS?", "Apakah Anda yakin ingin menutup SF2 TOOLS?"), 14, a.z0, Typeface.DEFAULT);
        LinearLayout.LayoutParams ml = new LinearLayout.LayoutParams(-1, -2);
        ml.topMargin = dp(a, 8);
        card.addView(msg, ml);

        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(-1, -2);
        rl.topMargin = dp(a, 22);
        card.addView(row, rl);

        TextView no = dialogButton(a, t(a, "Cancel", "Отмена", "Batal"), a.w0, a.y0);
        no.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                d.dismiss();
            }
        });
        TextView yes = dialogButton(a, t(a, "Exit", "Выйти", "Keluar"), LIME, INK);
        yes.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                d.dismiss();
                a.finish();
            }
        });
        LinearLayout.LayoutParams l1 = new LinearLayout.LayoutParams(0, dp(a, 48), 1f);
        l1.rightMargin = dp(a, 6);
        LinearLayout.LayoutParams l2 = new LinearLayout.LayoutParams(0, dp(a, 48), 1f);
        l2.leftMargin = dp(a, 6);
        row.addView(no, l1);
        row.addView(yes, l2);

        d.setContentView(card);
        glass(a, d.getWindow());
        exitDialog = d;
        d.show();
    }

    private static TextView dialogButton(MainActivity a, String label, int fill, int fg) {
        TextView b = text(a, label, 15, fg, Typeface.create("sans-serif-medium", Typeface.NORMAL));
        b.setGravity(Gravity.CENTER);
        GradientDrawable g = new GradientDrawable();
        g.setColor(fill);
        g.setCornerRadius(dp(a, 24));
        b.setBackground(g);
        press(b);
        return b;
    }

    /** Title of the work screen (the Open / Create mode). */
    public static String workTitle(MainActivity a) {
        return a.h == 0 ? t(a, "Open", "Открыть", "Buka") : t(a, "Create", "Создать", "Buat");
    }

    /** Adds the round back button at the start of the work screen title row. */
    public static void workHeader(final MainActivity a, LinearLayout row) {
        FrameLayout b = roundButton(a, IC_BACK, a.y0);
        b.setContentDescription(t(a, "Back", "Назад", "Kembali"));
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (a.k) {
                    Toast.makeText(a, t(a, "Operation in progress", "Выполняется операция",
                            "Operasi sedang berlangsung"), Toast.LENGTH_SHORT).show();
                    return;
                }
                onBack(a);
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(a, 44), dp(a, 44));
        lp.rightMargin = dp(a, 10);
        row.addView(b, 0, lp);
    }

    public static void pad(MainActivity a, View v) {
        v.setPadding(dp(a, 16), dp(a, 12), dp(a, 16), dp(a, 8));
    }

    private static boolean immersive;

    /**
     * Hook in onCreate. The original credit-text splash is hidden and replaced, one message later,
     * by SfSplash. The splash is full screen (status + navigation bars hidden, drawn under the
     * camera cut-out); showBars() brings the bars back when Home is built.
     */
    public static void splash(final MainActivity a, LinearLayout l) {
        l.setVisibility(View.INVISIBLE);
        hideBars(a);
        l.post(new Runnable() {
            @Override
            public void run() {
                if (!a.isFinishing() && !a.isDestroyed() && immersive) {
                    a.setContentView(new SfSplash(a));
                }
                offerCrashReport(a);
            }
        });
    }

    private static void hideBars(MainActivity a) {
        immersive = true;
        android.view.Window win = a.getWindow();
        android.view.WindowManager.LayoutParams lp = win.getAttributes();
        lp.layoutInDisplayCutoutMode = android.view.WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        win.setAttributes(lp);
        win.getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_FULLSCREEN
                | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
    }

    /** Leaves the full-screen splash: bars and normal cut-out handling come back for the app. */
    private static void showBars(MainActivity a) {
        if (!immersive) {
            return;
        }
        immersive = false;
        android.view.Window win = a.getWindow();
        android.view.WindowManager.LayoutParams lp = win.getAttributes();
        lp.layoutInDisplayCutoutMode = android.view.WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_DEFAULT;
        win.setAttributes(lp);
        chrome(a);
    }

    public static void progress(MainActivity a, ProgressBar p) {
        p.setIndeterminateTintList(ColorStateList.valueOf(tint(a)));
    }

    public static void seek(MainActivity a, SeekBar s) {
        ColorStateList c = ColorStateList.valueOf(tint(a));
        s.setProgressTintList(c);
        s.setThumbTintList(c);
        s.setProgressBackgroundTintList(ColorStateList.valueOf(a.x0));
    }

    public static void check(MainActivity a, CheckBox c) {
        c.setButtonTintList(new ColorStateList(
                new int[][]{{android.R.attr.state_checked}, {}},
                new int[]{tint(a), a.z0}));
    }

    // ---------------------------------------------------------------- shells

    private static View workShell(MainActivity a, View work) {
        work.setBackgroundColor(0);
        if (a.E != null) {
            a.E.setBackgroundColor(0);
        }
        FrameLayout root = new FrameLayout(a);
        root.setBackground(new SfBg(a.t0));
        root.addView(work, new FrameLayout.LayoutParams(-1, -1));
        return root;
    }

    private static View pageShell(MainActivity a) {
        FrameLayout root = new FrameLayout(a);
        root.setBackground(new SfBg(a.t0));

        ScrollView sv = new ScrollView(a);
        sv.setFillViewport(true);
        sv.setVerticalScrollBarEnabled(false);
        sv.setOverScrollMode(View.OVER_SCROLL_NEVER);

        LinearLayout body = new LinearLayout(a);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(a, 20), dp(a, 22), dp(a, 20), dp(a, 112));
        if (page == PAGE_SETTINGS) {
            settings(a, body);
        } else if (page == PAGE_ABOUT) {
            about(a, body);
        } else {
            home(a, body);
        }
        sv.addView(body, new FrameLayout.LayoutParams(-1, -2));
        root.addView(sv, new FrameLayout.LayoutParams(-1, -1));

        FrameLayout.LayoutParams nlp = new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM);
        nlp.setMargins(dp(a, 16), 0, dp(a, 16), dp(a, 14));
        root.addView(nav(a), nlp);
        return root;
    }

    // ------------------------------------------------------------------ Home

    private static void home(final MainActivity a, LinearLayout body) {
        LinearLayout top = new LinearLayout(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        FrameLayout badge = new FrameLayout(a);
        badge.setBackground(glassOval(a));
        ImageView em = new ImageView(a);
        em.setImageResource(IC_EMBLEM);
        badge.addView(em, new FrameLayout.LayoutParams(dp(a, 28), dp(a, 28), Gravity.CENTER));
        top.addView(badge, new LinearLayout.LayoutParams(dp(a, 46), dp(a, 46)));
        LinearLayout names = new LinearLayout(a);
        names.setOrientation(LinearLayout.VERTICAL);
        names.addView(text(a, "SF2 TOOLS", 15, a.y0, Typeface.create("sans-serif-medium", Typeface.NORMAL)));
        names.addView(text(a, "Shadow Fight 2", 12, a.z0, Typeface.DEFAULT));
        LinearLayout.LayoutParams nl = new LinearLayout.LayoutParams(-2, -2);
        nl.leftMargin = dp(a, 12);
        top.addView(names, nl);
        body.addView(top, new LinearLayout.LayoutParams(-1, -2));

        TextView head = text(a, t(a, "What would you like to do?", "Что вы хотите сделать?", "Apa yang ingin Anda lakukan?"),
                34, a.y0, Typeface.create("sans-serif-light", Typeface.NORMAL));
        head.setLineSpacing(0, 0.95f);
        LinearLayout.LayoutParams hl = new LinearLayout.LayoutParams(-1, -2);
        hl.topMargin = dp(a, 34);
        hl.bottomMargin = dp(a, 22);
        body.addView(head, hl);

        addCard(a, body, bigCard(a, true,
                t(a, "Open", "Открыть", "Buka"),
                t(a, "Browse and edit existing bundles", "Просмотр и редактирование готовых бандлов",
                        "Jelajahi dan edit bundle yang sudah ada"), IC_FOLDER, 0));
        addCard(a, body, bigCard(a, false,
                t(a, "Create", "Создать", "Buat"),
                t(a, "Build a new bundle from your files", "Сборка нового бандла из ваших файлов",
                        "Buat bundle baru dari file Anda"), IC_ADD, 1));

        View spacer = new View(a);
        body.addView(spacer, new LinearLayout.LayoutParams(-1, 0, 1f));
        TextView foot = text(a, t(a, "All processing is done offline, on your device",
                "Вся обработка выполняется офлайн, на вашем устройстве",
                "Seluruh proses berjalan offline di perangkat Anda"), 12, a.z0, Typeface.DEFAULT);
        foot.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams fl = new LinearLayout.LayoutParams(-1, -2);
        fl.topMargin = dp(a, 18);
        body.addView(foot, fl);
    }

    private static void addCard(MainActivity a, LinearLayout body, View card) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, dp(a, 168));
        lp.bottomMargin = dp(a, 12);
        body.addView(card, lp);
    }

    private static View bigCard(final MainActivity a, boolean lime, String title, String desc, int iconRes, final int mode) {
        FrameLayout card = new FrameLayout(a);
        int fg;
        int sub;
        if (lime) {
            GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                    new int[]{LIME_SOFT, LIME});
            g.setCornerRadius(dp(a, 32));
            card.setBackground(g);
            fg = INK;
            sub = 0xB30A0A0A;
        } else {
            card.setBackground(new SfGlass(dp(a, 32), dp(a, 1), a.t0, 0));
            fg = a.y0;
            sub = a.z0;
        }
        LinearLayout col = new LinearLayout(a);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(a, 22), dp(a, 20), dp(a, 22), dp(a, 20));
        col.addView(text(a, title, 38, fg, Typeface.create("sans-serif-light", Typeface.NORMAL)));
        col.addView(new View(a), new LinearLayout.LayoutParams(-1, 0, 1f));
        TextView d = text(a, desc, 13, sub, Typeface.DEFAULT);
        d.setPadding(0, 0, dp(a, 70), 0);
        col.addView(d);
        card.addView(col, new FrameLayout.LayoutParams(-1, -1));

        FrameLayout circle = new FrameLayout(a);
        GradientDrawable cg = new GradientDrawable();
        cg.setShape(GradientDrawable.OVAL);
        cg.setColor(lime ? INK : LIME);
        circle.setBackground(cg);
        ImageView ic = new ImageView(a);
        ic.setImageResource(iconRes);
        ic.setColorFilter(lime ? LIME : INK, PorterDuff.Mode.SRC_IN);
        circle.addView(ic, new FrameLayout.LayoutParams(dp(a, 24), dp(a, 24), Gravity.CENTER));
        FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(dp(a, 50), dp(a, 50), Gravity.TOP | Gravity.END);
        clp.setMargins(0, dp(a, 18), dp(a, 18), 0);
        card.addView(circle, clp);

        card.setContentDescription(title);
        card.setClickable(true);
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openWork(a, mode);
            }
        });
        press(card);
        return card;
    }

    /** Opens the original Open (0) / Create (1) screen. */
    private static void openWork(MainActivity a, int mode) {
        if (a.k) {
            return;
        }
        page = PAGE_WORK;
        if (a.h != mode) {
            a.v0(mode);
        } else {
            a.f();
        }
    }

    // -------------------------------------------------------------- Settings

    private static void settings(final MainActivity a, LinearLayout body) {
        body.addView(title(a, t(a, "Settings", "Настройки", "Pengaturan")));

        LinearLayout c1 = glassCard(a);
        c1.addView(label(a, t(a, "Appearance", "Оформление", "Tampilan")));
        c1.addView(segmented(a, new String[]{
                t(a, "System", "Система", "Sistem"),
                t(a, "Light", "Светлая", "Terang"),
                t(a, "Dark", "Тёмная", "Gelap")},
                a.getPreferences(0).getInt("sf_theme", 0), new Pick() {
                    @Override
                    public void pick(int i) {
                        applyTheme(a, i);
                    }
                }));
        addBlock(a, body, c1);

        LinearLayout c2 = glassCard(a);
        c2.addView(label(a, t(a, "Language", "Язык", "Bahasa")));
        c2.addView(segmented(a, new String[]{"English", "Indonesia", "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"},
                LANG_SLOT.length > a.g ? slotToIndex(a.g) : 0, new Pick() {
            @Override
            public void pick(int i) {
                applyLanguage(a, LANG_SLOT[i]);
            }
        }));
        addBlock(a, body, c2);
    }

    /** Segment index -> value of MainActivity.g (0 = English, 1 = Russian, 2 = Indonesian). */
    private static final int[] LANG_SLOT = {0, 2, 1};

    private static int slotToIndex(int g) {
        for (int i = 0; i < LANG_SLOT.length; i++) {
            if (LANG_SLOT[i] == g) {
                return i;
            }
        }
        return 0;
    }

    private interface Pick {
        void pick(int index);
    }

    private static View segmented(final MainActivity a, String[] labels, int selected, final Pick onPick) {
        LinearLayout bar = new LinearLayout(a);
        bar.setBackground(new SfGlass(dp(a, 28), dp(a, 1), a.t0, 0));
        bar.setPadding(dp(a, 4), dp(a, 4), dp(a, 4), dp(a, 4));
        for (int i = 0; i < labels.length; i++) {
            final int index = i;
            boolean on = i == selected;
            TextView s = text(a, labels[i], 14, on ? INK : a.y0, Typeface.create("sans-serif-medium", Typeface.NORMAL));
            s.setGravity(Gravity.CENTER);
            s.setSingleLine(true);
            if (on) {
                GradientDrawable g = new GradientDrawable();
                g.setColor(LIME);
                g.setCornerRadius(dp(a, 24));
                s.setBackground(g);
            }
            s.setClickable(true);
            s.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    onPick.pick(index);
                }
            });
            bar.addView(s, new LinearLayout.LayoutParams(0, dp(a, 44), 1f));
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(a, 12);
        bar.setLayoutParams(lp);
        return bar;
    }

    // ----------------------------------------------------------------- About

    private static void about(final MainActivity a, LinearLayout body) {
        body.addView(title(a, t(a, "About", "О приложении", "Tentang")));

        LinearLayout info = glassCard(a);
        LinearLayout head = new LinearLayout(a);
        head.setGravity(Gravity.CENTER_VERTICAL);
        ImageView em = new ImageView(a);
        em.setImageResource(IC_EMBLEM);
        head.addView(em, new LinearLayout.LayoutParams(dp(a, 40), dp(a, 40)));
        TextView name = text(a, "SF2 TOOLS", 18, a.y0, Typeface.create("sans-serif-medium", Typeface.NORMAL));
        LinearLayout.LayoutParams nl = new LinearLayout.LayoutParams(-2, -2);
        nl.leftMargin = dp(a, 12);
        head.addView(name, nl);
        info.addView(head);
        TextView desc = text(a, t(a,
                "A professional offline editor for Shadow Fight 2 Unity bundles. Open, export, replace and rebuild resources, textures, audio and XML directly on your device.",
                "Профессиональный офлайн-редактор Unity-бандлов Shadow Fight 2. Открывайте, экспортируйте, заменяйте и пересобирайте ресурсы, текстуры, аудио и XML прямо на устройстве.",
                "Editor offline profesional untuk bundle Unity Shadow Fight 2. Buka, ekspor, ganti, dan bangun ulang resource, tekstur, audio, serta XML langsung di perangkat Anda."),
                14, a.z0, Typeface.DEFAULT);
        desc.setLineSpacing(0, 1.1f);
        LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(-1, -2);
        dl.topMargin = dp(a, 14);
        info.addView(desc, dl);
        addBlock(a, body, info);

        addBlock(a, body, linkRow(a, IC_BOOK, false,
                t(a, "Workshop Guide", "Руководство Workshop", "Panduan Workshop"),
                t(a, "Learn how to use the tools", "Как работать с инструментами", "Pelajari cara menggunakan alat ini"),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        a.q0(-1);
                    }
                }));
        addBlock(a, body, linkRow(a, IC_REFRESH, true,
                t(a, "Check for updates", "Проверить обновления", "Periksa pembaruan"),
                t(a, "Opens the releases page in your browser", "Откроет страницу релизов в браузере", "Membuka halaman rilis di browser Anda"),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(UPDATE_URL));
                            a.startActivity(i);
                        } catch (Exception e) {
                            Toast.makeText(a, t(a, "No web browser available", "Веб-браузер недоступен",
                                    "Browser web tidak tersedia"), Toast.LENGTH_SHORT).show();
                        }
                    }
                }));

        addBlock(a, body, linkRow(a, IC_PEOPLE, false,
                t(a, "Developer", "Разработчик", "Pengembang"), "Versixty", null));

        body.addView(new View(a), new LinearLayout.LayoutParams(-1, 0, 1f));
        TextView ver = text(a, t(a, "Version ", "Версия ", "Versi ") + versionName(a), 13, a.z0, Typeface.DEFAULT);
        ver.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams vl = new LinearLayout.LayoutParams(-1, -2);
        vl.topMargin = dp(a, 22);
        body.addView(ver, vl);
    }

    private static String versionName(MainActivity a) {
        try {
            String v = a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionName;
            return v == null ? "" : v;
        } catch (PackageManager.NameNotFoundException e) {
            return "";
        }
    }

    private static View linkRow(MainActivity a, int iconRes, boolean limeIcon, String title, String sub,
                                View.OnClickListener click) {
        LinearLayout row = new LinearLayout(a);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setBackground(new SfGlass(dp(a, 28), dp(a, 1), a.t0, 0));
        row.setPadding(dp(a, 14), dp(a, 14), dp(a, 16), dp(a, 14));

        FrameLayout circle = new FrameLayout(a);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(limeIcon ? LIME : (a.t0 ? 0x24FFFFFF : 0x14000000));
        circle.setBackground(g);
        ImageView ic = new ImageView(a);
        ic.setImageResource(iconRes);
        ic.setColorFilter(limeIcon ? INK : a.y0, PorterDuff.Mode.SRC_IN);
        circle.addView(ic, new FrameLayout.LayoutParams(dp(a, 22), dp(a, 22), Gravity.CENTER));
        row.addView(circle, new LinearLayout.LayoutParams(dp(a, 46), dp(a, 46)));

        LinearLayout texts = new LinearLayout(a);
        texts.setOrientation(LinearLayout.VERTICAL);
        texts.addView(text(a, title, 16, a.y0, Typeface.create("sans-serif-medium", Typeface.NORMAL)));
        texts.addView(text(a, sub, 12, a.z0, Typeface.DEFAULT));
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, -2, 1f);
        tl.leftMargin = dp(a, 14);
        row.addView(texts, tl);

        row.setContentDescription(title + ", " + sub);
        if (click == null) {
            return row;      // plain information row
        }
        ImageView chev = new ImageView(a);
        chev.setImageResource(IC_CHEV);
        chev.setColorFilter(a.z0, PorterDuff.Mode.SRC_IN);
        row.addView(chev, new LinearLayout.LayoutParams(dp(a, 22), dp(a, 22)));

        row.setClickable(true);
        row.setOnClickListener(click);
        press(row);
        return row;
    }

    // ---------------------------------------------------------------- navbar

    private static View nav(final MainActivity a) {
        LinearLayout bar = new LinearLayout(a);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(a, 6), dp(a, 6), dp(a, 6), dp(a, 6));
        bar.setBackground(new SfGlass(dp(a, 40), dp(a, 1), a.t0, a.t0 ? 0xE60F0F0F : 0xE6F6F6F6));
        int[] icons = {IC_HOME, IC_TUNE, IC_INFO};
        String[] labels = {
                t(a, "Home", "Главная", "Beranda"),
                t(a, "Settings", "Настройки", "Pengaturan"),
                t(a, "About", "О приложении", "Tentang")};
        for (int i = 0; i < 3; i++) {
            final int index = i;
            boolean on = page == i;
            LinearLayout item = new LinearLayout(a);
            item.setGravity(Gravity.CENTER);
            GradientDrawable g = new GradientDrawable();
            ImageView ic = new ImageView(a);
            ic.setImageResource(icons[i]);
            ic.setColorFilter(on ? INK : a.y0, PorterDuff.Mode.SRC_IN);
            item.addView(ic, new LinearLayout.LayoutParams(dp(a, 24), dp(a, 24)));
            LinearLayout.LayoutParams lp;
            if (on) {
                g.setColor(LIME);
                g.setCornerRadius(dp(a, 30));
                TextView lbl = text(a, labels[i], 15, INK, Typeface.create("sans-serif-medium", Typeface.NORMAL));
                lbl.setSingleLine(true);
                LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(-2, -2);
                ll.leftMargin = dp(a, 8);
                item.addView(lbl, ll);
                lp = new LinearLayout.LayoutParams(0, dp(a, 56), 1f);
            } else {
                g.setShape(GradientDrawable.OVAL);
                g.setColor(a.t0 ? 0x1FFFFFFF : 0x14000000);
                lp = new LinearLayout.LayoutParams(dp(a, 56), dp(a, 56));
            }
            lp.setMargins(dp(a, 3), 0, dp(a, 3), 0);
            item.setBackground(g);
            item.setContentDescription(labels[i]);
            item.setClickable(true);
            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (page != index) {
                        page = index;
                        a.setContentView(pageShell(a));
                    }
                }
            });
            press(item);
            bar.addView(item, lp);
        }
        return bar;
    }

    // --------------------------------------------------------------- helpers

    private static void addBlock(MainActivity a, LinearLayout body, View v) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = dp(a, 12);
        body.addView(v, lp);
    }

    private static LinearLayout glassCard(MainActivity a) {
        LinearLayout c = new LinearLayout(a);
        c.setOrientation(LinearLayout.VERTICAL);
        c.setBackground(new SfGlass(dp(a, 28), dp(a, 1), a.t0, 0));
        c.setPadding(dp(a, 18), dp(a, 18), dp(a, 18), dp(a, 18));
        return c;
    }

    private static TextView title(MainActivity a, String s) {
        TextView t = text(a, s, 34, a.y0, Typeface.create("sans-serif-light", Typeface.NORMAL));
        t.setPadding(0, dp(a, 6), 0, dp(a, 22));
        return t;
    }

    private static TextView label(MainActivity a, String s) {
        TextView t = text(a, s, 13, a.z0, Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setLetterSpacing(0.04f);
        return t;
    }

    private static TextView text(MainActivity a, String s, float sp, int color, Typeface tf) {
        TextView t = new TextView(a);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setTypeface(tf);
        return t;
    }

    private static GradientDrawable glassOvalShape(MainActivity a) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(a.t0 ? 0x24FFFFFF : 0xB3FFFFFF);
        g.setStroke(dp(a, 1), a.t0 ? 0x33FFFFFF : 0xFFFFFFFF);
        return g;
    }

    private static GradientDrawable glassOval(MainActivity a) {
        return glassOvalShape(a);
    }

    private static FrameLayout roundButton(MainActivity a, int iconRes, int color) {
        FrameLayout f = new FrameLayout(a);
        f.setBackground(glassOvalShape(a));
        ImageView ic = new ImageView(a);
        ic.setImageResource(iconRes);
        ic.setColorFilter(color, PorterDuff.Mode.SRC_IN);
        f.addView(ic, new FrameLayout.LayoutParams(dp(a, 22), dp(a, 22), Gravity.CENTER));
        f.setClickable(true);
        press(f);
        return f;
    }

    private static void press(View v) {
        v.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent e) {
                int action = e.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) {
                    view.animate().scaleX(0.97f).scaleY(0.97f).setDuration(90).start();
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    view.animate().scaleX(1f).scaleY(1f).setDuration(140).start();
                }
                return false;
            }
        });
    }

    private static String t(MainActivity a, String en, String ru, String id) {
        return a.g == 1 ? ru : a.g == 2 ? id : en;
    }

    private static int dp(MainActivity a, float v) {
        return Math.round(v * a.getResources().getDisplayMetrics().density);
    }
}
