class RgaOcr < Formula
  include Language::Python::Virtualenv

  desc "Search PDFs, images and Office files with ripgrep-all and local OCR"
  homepage "https://github.com/luca-rui/rga-ocr"
  url "https://files.pythonhosted.org/packages/ec/14/e19de481d39cdf423cd22bfbaba4e807183e65f036f0a423bab12f75d8b2/rga_ocr-0.2.6-py3-none-any.whl"
  sha256 "aeb1a9697492caec5352414f0046b7c2c56eb30e4faa3dae89fe22580af7c4ce"
  license "MIT"
  revision 1

  depends_on :macos
  depends_on "pandoc"
  depends_on "python@3.14"
  depends_on "ripgrep"
  depends_on "ripgrep-all"

  on_arm do
    resource "pi-heif" do
      url "https://files.pythonhosted.org/packages/f5/4a/49ca58461582c03984957d87066ff3f3106e1e97b4893442ca3f2e623e77/pi_heif-1.4.0-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "3d5396f500e70de167307e0cabcc2b3895d2e623ad4243811f44d578b55c9e1c"
    end

    resource "pillow" do
      url "https://files.pythonhosted.org/packages/b5/f4/0bf6f1ac9ba7ee2ffe9914aeb410a1035a0c1a3c42f122388d7fc950bc4b/pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "d9b0a2bee3f3e03e9f29057aedb807dbf1e1d96ee1b9d0f422d9db6c8583271d"
    end

    resource "pypdfium2" do
      url "https://files.pythonhosted.org/packages/e7/bb/bf88a781a53c905022b25b2d1fb742c908f86b8076403471f626cc41a508/pypdfium2-5.15.2-py3-none-macosx_13_0_arm64.whl"
      sha256 "e71fe832e94421ac3c28d6a6ed4a9e61f22417089652d339f391c4ffc2a44c35"
    end
  end

  on_intel do
    resource "pi-heif" do
      url "https://files.pythonhosted.org/packages/35/79/eb28acbc84d7a62121c90d97b4e5672f221d4cc1e856f81ac590d40a1080/pi_heif-1.4.0-cp314-cp314-macosx_10_15_x86_64.whl"
      sha256 "13eceb34f2bfe06b1e59296e958a67cbe864adb10d30e825890e54111b895aa0"
    end

    resource "pillow" do
      url "https://files.pythonhosted.org/packages/84/a1/be060135d85187b25fa8b2573786c0e45c62ae27527fff5257675eb97f4a/pillow-13.0.0-cp314-cp314-macosx_10_15_x86_64.whl"
      sha256 "49c12af515073e9bf511e4ef736743bf70d531a643668722279314b937742ba4"
    end

    resource "pypdfium2" do
      url "https://files.pythonhosted.org/packages/09/de/9e7eda3ee1c00228d72f7fc53a370d76eed51fe5fea25debc428ac684e35/pypdfium2-5.15.2-py3-none-macosx_13_0_x86_64.whl"
      sha256 "7f296a298074d76fb7c3d1ecb80d7097a96778bf0ad9c5c48a0170e56e2c6821"
    end
  end

  # Keeps the install name that `install` gives pdfium on Intel.
  preserve_rpath

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/3b/e7/fc53dfd2f9469cce9be9c58385bdcdb5087e790c135c9dadd4cc8401bb3d/platformdirs-4.14.9-py3-none-any.whl"
    sha256 "d0d3a23e7ff282cfa94b77f5a22b81030dcb68ba0430f90c74f4bd8d090782ea"
  end

  resource "pyobjc-core" do
    url "https://files.pythonhosted.org/packages/1d/91/3022d410b18feb976ddd76ebc996f876de19d0e8aba9666ad7709048863f/pyobjc_core-13.1-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "46f7e1cbc9280c2ec6affb8d7ff463912c8f19b4718ae94add0f392340180125"
  end

  resource "pyobjc-framework-Cocoa" do
    url "https://files.pythonhosted.org/packages/13/ce/c98b78f33937457d46c74cf696e2fd6d9f295c1f65bb45be039bef2ee8ca/pyobjc_framework_cocoa-13.1-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "72f64c1990c424ccaa5ebc3014860220003b28269c41e35b0ad9f104e84baa43"
  end

  resource "pyobjc-framework-CoreML" do
    url "https://files.pythonhosted.org/packages/12/da/69b6290d8da15bf3b81887da0b60c92a092e3a34525506318942570398b1/pyobjc_framework_coreml-13.1-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "75fa60e465650c049f1135f7802998d67bb44661df347c6a66669d09dba23961"
  end

  resource "pyobjc-framework-Quartz" do
    url "https://files.pythonhosted.org/packages/d0/8f/3392e60db26d5cd28a83966d2ce7b1581d748681e054df4f2864f488b72d/pyobjc_framework_quartz-13.1-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "00c8a1d2b3927b6cdff43af3cbbe1e19cb78c8eefd277f66ec9b35cfd575537a"
  end

  resource "pyobjc-framework-Vision" do
    url "https://files.pythonhosted.org/packages/a1/da/b45146e14b21bd1bac163e0ab681086101b8f5a146d8b5c078dbb7a6a85e/pyobjc_framework_vision-13.1-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "010fcff659e2eefa2dea1711cb0b74f93cb680939d981ff6f4393de943fe3a9b"
  end

  def install
    # Every dependency is a resource, so the environment does not need to
    # see the packages of Homebrew's Python.
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: false)
    resources.each do |r|
      r.stage do
        venv.pip_install Pathname.pwd/r.downloader.basename
      end
    end
    venv.pip_install_and_link buildpath/File.basename(stable.url)

    # The Intel build of pdfium has no room in its header for the long
    # install name Homebrew would write. pypdfium2 loads the library by
    # path, so a short name that Homebrew leaves alone does the job.
    return unless Hardware::CPU.intel?

    pdfium = venv.site_packages/"pypdfium2_raw/libpdfium.dylib"
    MachO::Tools.change_dylib_id(pdfium, "@rpath/libpdfium.dylib")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rga-ocr --version")
    assert_match(/vision\s+yes/, shell_output("#{bin}/rga-ocr --engines"))
  end
end
