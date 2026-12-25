class SweetpadNailington < Formula
  desc "Nailington's SweetPad fork for local and remote Apple development"
  homepage "https://github.com/Nailington/sweetpad"
  version "0.1.12-nailington.5"
  license "MIT"

  on_macos do
    url "https://github.com/Nailington/sweetpad/releases/download/cli-v0.1.12-nailington.5/sweetpad-cli-0.1.12-nailington.5-macos-universal.tar.gz"
    sha256 "2d3cf222de9d73ffc8ad5f3008fb0ef163c591e59e3fe25d3e96e353839df66d"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Nailington/sweetpad/releases/download/cli-v0.1.12-nailington.5/sweetpad-cli-0.1.12-nailington.5-linux-x64.tar.gz"
    sha256 "8d13082cf3d0e64c042131efe8b1622cadf445bb870eb89211b9b772bce001ba"
  end

  conflicts_with "sweetpad", because: "both install the sweetpad command"

  def install
    bin.install "sweetpad"
    bin.install_symlink bin/"sweetpad" => "sweetpad-nailington"
  end

  test do
    assert_match "sweetpad #{version}", shell_output("#{bin}/sweetpad --version")
  end
end
