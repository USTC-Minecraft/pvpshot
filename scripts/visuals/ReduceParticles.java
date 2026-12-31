import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.lang.classfile.ClassFile;
import java.lang.classfile.CodeBuilder;
import java.lang.classfile.CodeElement;
import java.lang.classfile.CodeTransform;
import java.lang.classfile.Instruction;
import java.lang.classfile.MethodModel;
import java.lang.classfile.MethodTransform;
import java.lang.classfile.instruction.ConstantInstruction;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.Map;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/**
 * Offline, version-locked visual tuning for a separately supplied server mod. Run with JDK 25. Does
 * not load game classes or modify the input archive.
 */
public final class ReduceParticles {
  static final String INPUT_SHA256 =
      "cd4d727b4a23cbf0303648c2346436a5586b9a7cb58c9f91ed0b581603f7a480";
  static final String WEAPONS = "pvpshot/weapon/WeaponSystems.class";

  // Instruction offsets are specific to the exact build above. Never replace a
  // shared constant-pool entry: damage calculations may use the same number.
  record Site(String method, int offset) {}

  record Change(Number before, Number after) {}

  static final Map<Site, Change> CHANGES =
      Map.of(
          new Site("tickSmg", 391), new Change(3.0, 6.0), // tracer spacing
          new Site("fireShotgun", 369), new Change(2.0, 6.0), // tracer spacing
          new Site("updateStrike", 402), new Change(48, 10), // descending smoke
          new Site("updateStrike", 446), new Change(32, 8), // descending flame
          new Site("updateStrike", 500), new Change(8, 2), // extra emitters
          new Site("updateStrike", 735), new Change(25, 8)); // orbital flame

  static String digest(byte[] data) throws NoSuchAlgorithmException {
    return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(data));
  }

  private static CodeTransform adjust(String method, Set<Site> seen) {
    return new CodeTransform() {
      private int offset;

      @Override
      public void accept(CodeBuilder out, CodeElement item) {
        if (!(item instanceof Instruction instruction)) {
          out.with(item);
          return;
        }
        Site site = new Site(method, offset);
        offset += instruction.sizeInBytes();
        Change change = CHANGES.get(site);
        if (change == null) {
          out.with(item);
          return;
        }
        if (!(instruction instanceof ConstantInstruction constant)
            || !change.before().equals(constant.constantValue())
            || !seen.add(site)) {
          throw new IllegalStateException("Unexpected instruction at " + site);
        }
        // Retain instruction widths and jump offsets. The JDK may regenerate stack maps.
        switch (instruction.opcode()) {
          case LDC2_W -> out.ldc((Double) change.after());
          case BIPUSH -> out.bipush((Integer) change.after());
          default -> throw new IllegalStateException("Unexpected opcode at " + site);
        }
      }
    };
  }

  static byte[] reduce(byte[] original) {
    ClassFile cf = ClassFile.of();
    var seen = new HashSet<Site>();
    byte[] result =
        cf.transformClass(
            cf.parse(original),
            (cb, element) -> {
              if (element instanceof MethodModel method
                  && CHANGES.keySet().stream()
                      .anyMatch(s -> method.methodName().equalsString(s.method()))) {
                var transform = adjust(method.methodName().stringValue(), seen);
                cb.transformMethod(method, MethodTransform.transformingCode(transform));
              } else {
                cb.with(element);
              }
            });
    if (!seen.equals(CHANGES.keySet())) {
      throw new IllegalStateException("Incomplete patch: " + seen);
    }
    return result;
  }

  static byte[] build(byte[] input) throws IOException, NoSuchAlgorithmException {
    if (!INPUT_SHA256.equals(digest(input))) {
      throw new IllegalArgumentException(
          "Unsupported or already patched mod. Check the input SHA-256.");
    }
    var buffer = new ByteArrayOutputStream();
    int targets = 0;
    try (var src = new ZipInputStream(new ByteArrayInputStream(input));
        var dst = new ZipOutputStream(buffer)) {
      for (ZipEntry entry; (entry = src.getNextEntry()) != null; ) {
        ZipEntry copy = new ZipEntry(entry.getName());
        copy.setTimeLocal(entry.getTimeLocal());
        dst.putNextEntry(copy);
        if (entry.getName().equals(WEAPONS)) {
          targets++;
          dst.write(reduce(src.readAllBytes()));
        } else {
          src.transferTo(dst);
        }
        dst.closeEntry();
      }
    }
    if (targets != 1) {
      throw new IllegalStateException("Expected one weapon class");
    }
    return buffer.toByteArray();
  }

  public static void main(String[] args) throws Exception {
    if (args.length != 2) {
      throw new IllegalArgumentException("java ReduceParticles.java INPUT.jar NEW_OUTPUT.jar");
    }
    byte[] result = build(Files.readAllBytes(Path.of(args[0])));
    Files.write(Path.of(args[1]), result, StandardOpenOption.CREATE_NEW);
    System.out.println("Patched six visual constants. Output SHA-256 " + digest(result));
  }
}
