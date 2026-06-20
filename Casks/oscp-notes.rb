cask "oscp-notes" do
 arch arm: "arm64"

 version "1.1"

 # arm64 only for v1.1; Intel build is queued for a future release.
 sha256 arm: "b20d74527c7685ada89d6831b8415cc53b1c63ce9fac0f4625179a3431d0e479"

 url "https://github.com/th3cyb3rc0p/oscp-notes-app/releases/download/v#{version}/OSCP-Notes-v#{version}-macOS-#{arch}.zip",
 verified: "github.com/th3cyb3rc0p/oscp-notes-app/"
 name "OSCP Notes"
 desc "Cross-platform desktop notebook for OSCP exam prep: markdown notes, payload library, encrypted vault, exam tracker"
 homepage "https://github.com/th3cyb3rc0p/oscp-notes-app"

 livecheck do
 url :url
 strategy :github_latest
 end

 depends_on macos: ">= :ventura"

 app "OSCP-Notes.app"

 zap trash: [
 "~/Library/Application Support/OSCP-Notes",
 "~/Library/Preferences/local.oscp.notes.plist",
 "~/Library/Saved Application State/local.oscp.notes.savedState",
 ]

 caveats <<~EOS
 OSCP Notes stores your notes, payloads, tracker progress, and vault entries in:

 ~/OSCP-Notes/

 The data folder is created automatically on first launch. To open it, choose
 File → Reveal Data Folder inside the app.

 To back up your data, copy ~/OSCP-Notes/data/notes.db. To wipe everything,
 delete that file.
 EOS
end
