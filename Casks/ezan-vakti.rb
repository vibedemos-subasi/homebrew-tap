# vibedemos-subasi: GitHub kullanıcı adınızla değiştirin (aşağıdaki "user" değişkeni + homepage).
cask "ezan-vakti" do
  version "1.2"
  sha256 "69075df0c332af53a12667022c023678d35512b084c5b0ffdf62ef5092835adf"

  user = "vibedemos-subasi"

  url "https://github.com/#{user}/ezan-vakti/releases/download/v#{version}/EzanVakti-#{version}.dmg"
  name "Ezan Vakti"
  desc "Menü çubuğunda namaz vakitlerini ve ezan geri sayımını gösterir"
  homepage "https://#{user}.github.io/ezan-vakti"

  depends_on macos: ">= :sonoma"

  app "EzanVakti.app"

  # Uygulama imzasız/noter onaysız olduğundan Gatekeeper ilk açılışta engeller.
  # Karantina özniteliğini kaldırarak bu engeli aşıyoruz.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/EzanVakti.app"],
                   must_succeed: false
  end

  zap trash: "~/Library/Preferences/local.ezanvakti.menubar.plist"

  caveats <<~EOS
    Bu uygulama Apple tarafından imzalanmamış/noter onaylı değildir. Kurulumda
    karantina bayrağı otomatik kaldırılır; yine de macOS engellerse bir kez:
      Sistem Ayarları › Gizlilik ve Güvenlik › "Yine de Aç" (Open Anyway)
    adımını uygulayın.
  EOS
end
