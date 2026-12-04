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

  zap trash: "~/Library/Preferences/local.ezanvakti.menubar.plist"

  caveats <<~EOS
    Uygulamanın Apple noter onayı yoktur. İlk açılışta macOS engellerse
    Sistem Ayarları › Gizlilik ve Güvenlik bölümünde “Yine de Aç”ı seçin.
  EOS
end
