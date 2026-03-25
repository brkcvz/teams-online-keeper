# Teams Online Keeper 🟢

> **TR:** Microsoft Teams'de sürekli "Çevrimiçi" görünmeni sağlayan hafif bir Windows aracı.
>
> **EN:** A lightweight Windows utility that keeps your Microsoft Teams status as "Online" at all times.

---

## Türkçe

### Ne İşe Yarar?
**Teams Online Keeper**, Microsoft Teams'in belirli bir süre hareketsizlik sonrasında durumunuzu otomatik olarak "Uzakta" ya da "Meşgul" yapmasını engeller.

Arka planda çalışarak:
- Her 60 saniyede bir fareyi küçük bir hareketle oynatır (Teams bunu aktiflik olarak algılar)
- Windows'un ekran kilidini ve uyku moduna geçmesini engeller
- Pencereyi kapattığınızda sistem ayarlarını otomatik olarak eski haline getirir

### Nasıl Kullanılır?

**Yöntem 1 – Doğrudan İndirip Çalıştır:**
1. Sağ üstteki **Releases** bölümünden ya da doğrudan şu bağlantıdan indirin:
   ```
   https://raw.githubusercontent.com/brkcvz/teams-online-keeper/main/teams_online_keeper.bat
   ```
2. İndirilen `.bat` dosyasına çift tıklayın.
3. Açılan siyah pencere çalıştığı sürece Teams durumunuz "Çevrimiçi" kalır.
4. Durdurmak için pencereyi kapatmanız yeterlidir.

**Yöntem 2 – PowerShell ile İndir ve Çalıştır:**
```powershell
$url = "https://raw.githubusercontent.com/brkcvz/teams-online-keeper/main/teams_online_keeper.bat"
$out = "$env:TEMP\teams_online_keeper.bat"
Invoke-WebRequest -Uri $url -OutFile $out
Start-Process $out
```

### Gereksinimler
- Windows 10 / 11
- PowerShell 5.0+ (Windows'ta varsayılan olarak yüklüdür)
- Yönetici yetkisi **gerekmez**

### Nasıl Çalışır?
Araç; `user32.dll` ve `kernel32.dll` Windows API'larını kullanarak fareyi piksel düzeyinde hareket ettirir ve `SetThreadExecutionState` ile sistemin uyku moduna geçmesini engeller. Tüm işlemler geçici bir PowerShell betiği aracılığıyla yapılır ve program kapandığında bu dosya otomatik silinir.

---

## English

### What Does It Do?
**Teams Online Keeper** prevents Microsoft Teams from automatically changing your status to "Away" or "Busy" after a period of inactivity.

Running in the background, it:
- Moves the mouse slightly every 60 seconds (Teams detects this as activity)
- Prevents Windows from locking the screen or entering sleep mode
- Automatically restores system settings when the window is closed

### How to Use

**Method 1 – Download and Run:**
1. Download the file from the **Releases** section or directly via:
   ```
   https://raw.githubusercontent.com/brkcvz/teams-online-keeper/main/teams_online_keeper.bat
   ```
2. Double-click the downloaded `.bat` file.
3. As long as the black window is open, your Teams status stays "Online".
4. Close the window to stop it.

**Method 2 – Download and Run via PowerShell:**
```powershell
$url = "https://raw.githubusercontent.com/brkcvz/teams-online-keeper/main/teams_online_keeper.bat"
$out = "$env:TEMP\teams_online_keeper.bat"
Invoke-WebRequest -Uri $url -OutFile $out
Start-Process $out
```

### Requirements
- Windows 10 / 11
- PowerShell 5.0+ (built-in on Windows)
- No administrator privileges required

### How It Works
The tool uses `user32.dll` and `kernel32.dll` Windows APIs to move the mouse at pixel level and calls `SetThreadExecutionState` via `kernel32.dll` to prevent the system from sleeping. Everything runs through a temporary PowerShell script that is automatically deleted when the program exits.

---

## License

MIT — free to use, modify, and distribute.
