cask "bubuddy" do
  arch arm: "aarch64"

  version "0.2.126"
  sha256 "d70557e0f10f5af22fbff1b2950b3136783a029c829693a1ca38a5beeb179165"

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
