
# 🔓 Cracked — ZIP Password Recovery & Extractor

A simple **Bash-based tool** for automating the recovery and extraction of password-protected ZIP files using `zip2john`, `john`, and extraction tools like `unzip` or `7z`.

> ⚠️ **Disclaimer:** This tool is intended for educational and authorized testing purposes only.  
> Do **not** use it on files you don’t own or have permission to test.

---

## 📦 Features
- Automates `zip2john` + `john` workflow
- Extracts recovered ZIPs automatically
- Fallback to `7z` if `unzip` fails
- Shows progress without deliberately printing recovered passwords
- Beginner-friendly installation

---

## 🧰 Requirements

You must be running **Linux (Kali, Ubuntu, Debian, etc.)**

Make sure the following packages are installed:

```bash
sudo apt update
sudo apt install -y john p7zip-full unzip
```

---

## ⚙️ Installation

### Option 1 — Quick Install

Clone the repository and make the script executable:

```bash
cd ~
git clone https://github.com/Fasal17/zip-password-recovery-tool.git
cd zip-password-recovery-tool
chmod +x cracked
```

You can now run it directly:

```bash
./cracked
```

---

### Option 2 — System-wide install

Install globally so you can run `cracked` from anywhere:

```bash
sudo cp cracked /usr/local/bin/
sudo chmod +x /usr/local/bin/cracked
```

Then test:

```bash
cracked
```

---

## 🧪 Usage

### 1️⃣ Run against default ZIP (Downloads.zip in Desktop)

```bash
cracked
```

It will automatically look for:

```
~/Desktop/Downloads.zip
```

### 2️⃣ Run against a specific ZIP file

```bash
cracked /path/to/yourfile.zip
```

### 3️⃣ Output

* Extracted files will appear in a folder like:

  ```
  unlocked_zip/
  ```
* Output is printed to the terminal; the script does not create a log file. Treat generated hashes, extracted files and recovery history as sensitive. Recovery or extraction programs can expose passwords to local process inspection; this is a personal-lab helper, not a credential-safe production recovery service.

---

## 🧩 Example

```bash
cracked ~/Downloads/secret.zip
```

If the password is found, you’ll see:

```
Password recovered (not displayed)
[✔] Extracted successfully to unlocked_zip/
```

---

## 🧑‍💻 Developer Notes

To modify the script:

```bash
nano cracked
```
---

## 🐛 Troubleshooting

| Problem                      | Solution                                                                            |
| ---------------------------- | ----------------------------------------------------------------------------------- |
| `command not found: cracked` | Ensure you made it executable (`chmod +x cracked`) or installed to `/usr/local/bin` |
| `Permission denied`          | Check ownership and filesystem permissions; avoid running as root. |
| `No password found`          | Recovery is not guaranteed. |
| `Repository not found`       | Make sure your GitHub remote URL is correct                                         |

---

## Offline safety checks

Run `bash -n cracked` and `bash tests/test_cli.sh`. These checks use no protected archive, cracking program, or wordlist. Existing output and hash paths are refused rather than overwritten. Use a fresh destination.

## Continuous verification

The included GitHub Actions workflow runs offline checks on pushes and pull requests. It does not test external targets or perform real password recovery.
