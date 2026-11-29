# Linux System Profile

**Student:** Abhinesh Kumar Singh  
**Course:** B.Tech CSE (AI & ML)  
**University:** K.R. Mangalam University  
**Environment:** Ubuntu on Windows Subsystem for Linux 2 (WSL2)

## 1. System Specifications

| Component | Specification |
|---|---|
| CPU Model | 11th Gen Intel(R) Core(TM) i5-11320H @ 3.20GHz |
| CPU Cores | 4 physical cores |
| Logical Processors | 8 |
| Total RAM | 3.7 GiB |
| Available RAM | 3.3 GiB |
| Primary Virtual Storage | 1 TB virtual disk (sdd) |
| Storage Type | WSL2 virtual disk; physical SSD/HDD type not verified |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |
| Architecture | x86_64 |

**Note:** The hardware information was collected using `lscpu`, `free -h`, `lsblk`, `/etc/os-release`, and `uname -a`. Since this system runs inside WSL2, the storage devices shown by Linux are virtual devices and do not independently identify the physical drive type.

## 2. Binary Number Representation

### A. Decimal 75 to Binary

To convert decimal 75 into binary, repeatedly divide the number by 2 and record each remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top:

**75 (decimal) = 1001011 (binary)**

### B. Binary 110101 to Decimal

Using the positional weight method, multiply each binary digit by its corresponding power of 2, starting from 2^0 on the right.

110101 (binary)

= (1 × 2^5) + (1 × 2^4) + (0 × 2^3) + (1 × 2^2) + (0 × 2^1) + (1 × 2^0)

= 32 + 16 + 0 + 4 + 0 + 1

**= 53 (decimal)**

### C. Why Computers Use Binary

Computers use binary internally because electronic circuits can reliably represent two states, such as ON (1) and OFF (0), making data storage and processing simpler and more reliable.

---

## 3. Commands Used

- `lscpu` — Displays CPU architecture and processor information.
- `free -h` — Displays memory usage in human-readable format.
- `lsblk` — Lists block storage devices.
- `uname -a` — Displays kernel and system information.
- `cat /etc/os-release` — Displays operating system details.
