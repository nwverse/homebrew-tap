class Personad < Formula
  desc "Command-line tools for a self-hosted Persona assistant"
  homepage "https://github.com/nwverse/persona"
  if Hardware::CPU.arm?
    url "https://github.com/nwverse/persona/releases/download/v0.28.0/personad-darwin-arm64.gz"
    sha256 "122fe3630f9defb43899c7dcd2be834b45d351130ebc3b96db56face9a419ab9"
  else
    url "https://github.com/nwverse/persona/releases/download/v0.28.0/personad-darwin-amd64.gz"
    sha256 "16cb0be8c287867302f0b91736d2316c63fcd5208ae1ca34fa0c691593e9ef66"
  end
  license "MIT"

  depends_on :macos

  def install
    bin.install File.basename(stable.url, ".gz") => "personad"
  end

  def caveats
    <<~EOS
      To set up a new hub on this Mac, start Docker Desktop or OrbStack and run:
        #{opt_bin}/personad hub setup

      Persona manages the hub's runtime copy and login services. Upgrading or
      uninstalling this CLI leaves an initialized hub and its data in place.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/personad version")
  end
end
