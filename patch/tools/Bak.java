import brut.androlib.src.SmaliDecoder;
import java.io.File;

/** Minimal baksmali driver (uses apktool's own decoder): java -cp apktool.jar:. Bak in.zip outDir */
public class Bak {
    public static void main(String[] args) throws Exception {
        SmaliDecoder.decode(new File(args[0]), new File(args[1]), "classes.dex", false, 26);
    }
}
