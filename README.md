
````markdown
# 🔓 Cracked — ZIP Password Recovery & Extractor

A simple **Bash-based tool** for automating the recovery and extraction of password-protected ZIP files using `zip2john`, `john`, and extraction tools like `unzip` or `7z`.

> ⚠️ **Disclaimer:** This tool is intended for educational and authorized testing purposes only.  
> Do **not** use it on files you don’t own or have permission to test.

---

## 📦 Features
- Automates `zip2john` + `john` workflow
- Extracts recovered ZIPs automatically
- Fallback to `7z` if `unzip` fails
- Logs actions and results
- Beginner-friendly installation

---

## 🧰 Requirements

You must be running **Linux (Kali, Ubuntu, Debian, etc.)**

Make sure the following packages are installed:

```bash
sudo apt update
sudo apt install -y john p7zip-full unzip
````

---

## ⚙️ Installation

### Option 1 — Quick Install

Clone the repository and make the script executable:

```bash
cd ~
git clone https://github.com/Fasal17/cracked-tool.git
cd cracked-tool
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
* Logs will be stored as:

  ```
  cracked.log
  ```

---

## 🧩 Example

```bash
cracked ~/Downloads/secret.zip
```

If the password is found, you’ll see:

```
[✔] Password found: mypassword123
[✔] Extracted successfully to unlocked_zip/
```

---

## 🧑‍💻 Developer Notes

To modify the script:

```bash
nano cracked
---

## 🐛 Troubleshooting

| Problem                      | Solution                                                                            |
| ---------------------------- | ----------------------------------------------------------------------------------- |
| `command not found: cracked` | Ensure you made it executable (`chmod +x cracked`) or installed to `/usr/local/bin` |
| `Permission denied`          | Run with `sudo`                                                                     |
| `No password found`          | Try adding more wordlists in `/usr/share/wordlists/`                                |
| `Repository not found`       | Make sure your GitHub remote URL is correct                                         |

---
