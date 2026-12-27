cask "bubuddy" do
  arch arm: "aarch64"

  version "0.2.127"
  sha256 "b3651f7d0d9f5d27a41deac52d85ce233cbb8f4cf2d89ea3ee3cfe2f21b2d3cf"

  # Replace url with your domestic CDN / Cloudflare R2 mirror for faster downloads in China.
  url "https://github.com/meteordu/bubuddy/releases/download/v#{version}/bubuddy_#{version}_#{arch}.dmg"
  name "bubuddy"
  desc "Select text to polish with AI while a desktop pet keeps you company"
  homepage "https://github.com/meteordu/bubuddy"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "bubuddy.app"

  caveats <<~EOS
    bubuddy is locally self-signed and not yet Apple-notarized.
    On first launch, if macOS shows a security prompt, open:
      System Settings -> Privacy & Security -> Open Anyway (仍要打开)
  EOS
end
