cask "bubuddy" do
  arch arm: "aarch64"

  version "0.2.130"
  sha256 "3df446113b31ff387f7ea476e9c4cee64bc50bd05047f10c8b7f9a5d7a76973f"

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
