package com.skyport.bundleworkshop;

import android.content.Context;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;

/**
 * Indonesian slot of the language switch (MainActivity.g == 2).
 * The original app calls w0(english, russian, third) everywhere; for Indonesian the English text
 * is looked up in assets/i18n/id.tsv (one "english<TAB>indonesian" pair per line, \n \t \\ escaped).
 * Unknown strings fall back to English.
 */
public final class SfI18n {
    private static HashMap<String, String> map;

    private SfI18n() {
    }

    public static String tr(MainActivity a, String en) {
        if (en == null) {
            return null;
        }
        HashMap<String, String> m = load(a);
        String v = m.get(en);
        return v != null ? v : en;
    }

    private static synchronized HashMap<String, String> load(Context ctx) {
        if (map != null) {
            return map;
        }
        HashMap<String, String> m = new HashMap<String, String>();
        try {
            InputStream in = ctx.getAssets().open("i18n/id.tsv");
            try {
                BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
                String line;
                while ((line = r.readLine()) != null) {
                    int tab = line.indexOf('\t');
                    if (tab > 0) {
                        m.put(unescape(line.substring(0, tab)), unescape(line.substring(tab + 1)));
                    }
                }
            } finally {
                in.close();
            }
        } catch (Exception ignored) {
            // missing or unreadable asset: every string falls back to English
        }
        map = m;
        return m;
    }

    private static String unescape(String s) {
        if (s.indexOf('\\') < 0) {
            return s;
        }
        StringBuilder b = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch == '\\' && i + 1 < s.length()) {
                char n = s.charAt(++i);
                b.append(n == 'n' ? '\n' : n == 't' ? '\t' : n);
            } else {
                b.append(ch);
            }
        }
        return b.toString();
    }
}
