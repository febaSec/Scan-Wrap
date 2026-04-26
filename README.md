# 🔍 ScanWrap

> Lightweight reconnaissance wrapper written in Bash

ScanWrap is a simple Bash-based tool for automating basic reconnaissance tasks: subdomain enumeration and HTTP service probing.

It combines the power of `subfinder` and `httpx` to quickly map a target’s attack surface.

---

## ⚙️ Features

* 🔎 Subdomain enumeration using `subfinder`
* 🌐 HTTP/HTTPS probing using `httpx`
* ⚡ Parallel scanning (multi-threading)
* 📊 Result classification:

  * `[SAFE]` — standard responses
  * `[CRITICAL]` — potentially interesting targets (e.g., Apache, API)
  * `[DEAD]` — unreachable hosts
* 📝 Output logging to file

---

## 🧰 Requirements

Make sure the following tools are installed:

* `bash`
* `subfinder`
* `httpx`
* `jq`

---

## 📦 Installation

```bash
git clone https://github.com/yourusername/scanwrap.git
cd scanwrap
chmod +x scaner-wrap.sh
```

---

## 🚀 Usage

### Basic scan

```bash
./scaner-wrap.sh -t example.com
```

---

### With custom thread count

```bash
./scaner-wrap.sh -t example.com -p 10
```

---

### Save output to file

```bash
./scaner-wrap.sh -t example.com -o result.log
```

---

## ⚡ Options

| Option | Description                            |
| ------ | -------------------------------------- |
| `-t`   | Target domain (required)               |
| `-p`   | Number of threads (default: 3)         |
| `-o`   | Output file (default: scan_result.log) |
| `-h`   | Show help                              |

---

## 📊 Example Output

```text
[CRITICAL] https://api.example.com (Code: 200, Srv: Apache)
[SAFE] https://www.example.com (Code: 200)
[DEAD] https://old.example.com
```

---

## 🧠 How It Works

1. Collects subdomains using `subfinder`
2. Probes each target using `httpx`
3. Parses JSON responses with `jq`
4. Classifies results
5. Saves structured output to a log file

---

## ⚠️ Disclaimer

This tool is intended for educational purposes and authorized security testing only (e.g., bug bounty programs, penetration testing with permission).

---

## 📌 Notes

* Built as part of a learning process and portfolio
* Continuously improving over time

---

## 📜 License

MIT
