for f in *.zig; do
  # replace the first line with the new mmio import
  sed -i.bak '1s|.*|const mmio = @import("microzig").mmio;|' "$f"
done
