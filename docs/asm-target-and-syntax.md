# ASM 目标 CPU 与语法风格

## 一句话结论

| 问题 | 答案 |
|------|------|
| 什么 CPU | **x86-64（AMD64 / Intel 64）**，64 位 x86，不是 ARM64、不是 RISC-V |
| 什么调用约定 | **System V AMD64 ABI**（Linux 用户态），目标文件格式 **ELF64** |
| 什么语法风格 | **NASM（Intel 语法）**，不是 AT&T / GAS 语法 |

本仓库所有 `solution.asm`（当前 631 个）都用同一种风格写成，没有混用 AT&T。

## 1. 目标平台

| 项目 | 取值 | 依据 |
|------|------|------|
| CPU 架构 | x86-64 | `objdump -f` 输出 `architecture: i386:x86-64` |
| 位宽 | 64 位 | 代码使用 `r8`–`r15`、`qword` 内存访问 |
| 目标系统 | Linux | `CMakeLists.txt` 在 `WIN32` 下直接 `FATAL_ERROR` |
| 目标文件格式 | ELF64 | `set(CMAKE_ASM_NASM_OBJECT_FORMAT elf64)` |
| 汇编器 | NASM | `project(leetcode-asm LANGUAGES C ASM_NASM)` |
| 构建/CI | Ubuntu + nasm + cmake + build-essential | `.github/workflows/ci.yml` |

汇编产物的实测结果（`file` / `objdump`）：

```text
ELF 64-bit LSB relocatable, x86-64, version 1 (SYSV), not stripped
file format elf64-x86-64
architecture: i386:x86-64
```

`version 1 (SYSV)` 即 System V ABI，对应 Linux 参数传递规则，而不是 Windows x64 的
`RCX/RDX/R8/R9` 约定。因此本项目**不能在 Windows 原生 MSVC/MinGW 下构建**，需在 WSL、
Linux 容器或 Linux CI 中编译。

## 2. 指令集基线：能在什么 CPU 上跑

全部 631 个 `solution.asm` 只使用 x86-64 基线整数指令，没有使用任何可选扩展：

- 用到的：`mov`、`lea`、`add`、`sub`、`imul`、`idiv`、`cmp`、`test`、`jcc`、
  `cmovcc`（`cmovg`/`cmovl`/`cmovs`）、`bt`/`bts`、`bsr`、`shl`/`shr`/`sar`、
  `xor`/`and`/`or`/`not`、`push`/`pop`/`call`/`ret`。
- **没有用到**：SSE / AVX / AVX2 / AVX-512（无 `xmm`/`ymm`/`zmm`）、
  `POPCNT` / `LZCNT` / `TZCNT`、BMI1/BMI2（`andn`、`shlx`、`blsr` 等）、`CPUID`。
  全仓库检索 `popcnt|lzcnt|tzcnt|xmm|ymm|zmm|movdqu` 等关键词无任何命中。

指令年代与门槛：

| 指令 | 引入 | 说明 |
|------|------|------|
| `bsr`、`bt`、`bts` | i386 | 32 位时代就有 |
| `cmovcc` | i686 / P6 | 任何 x86-64 CPU 都支持 |
| 64 位寄存器与寻址 | x86-64 | **这是唯一的硬门槛** |

结论：**任意 x86-64 CPU 都能运行**（Intel Core 2 之后、AMD K8 之后的全部产品，
含云主机与虚拟机），不需要 `-march=native` 之类的编译选项，也不需要运行时特性检测。
反过来，**32 位 x86 无法编译**——`r8`–`r15`、`qword` 操作数都是 64 位专属。

另外，虽然题目涉及 popcount 场景（如 191、461），实现里用的是
`n &= n - 1` 这类循环算法，而不是 `POPCNT` 指令，所以不会受 CPU 特性影响。

## 3. 语法风格：NASM / Intel 语法

以 `problems/0001-two-sum/solution.asm` 为例：

```nasm
default rel

section .bss
align 4
two_sum_result:
    resd 2

section .text
global twoSum
twoSum:
    mov     eax, dword [rdi + r9*4]   ; 目标在前，源在后
    cmp     eax, edx
    je      .found
```

与 AT&T / GAS 语法的差异：

| 维度 | 本仓库（NASM / Intel） | AT&T / GAS |
|------|------------------------|------------|
| 操作数顺序 | `mov dest, src`（目标在前） | `movl %esi, %eax`（源在前） |
| 寄存器 | `rdi`、`eax` | `%rdi`、`%eax` |
| 立即数 | `16`、`0x10` | `$16`、`$0x10` |
| 内存寻址 | `[rdi + r8*4 + 8]` | `8(%rdi,%r8,4)` |
| 操作数大小 | 前缀 `dword` / `qword` | 指令后缀 `movl` / `movq` |
| 段/节 | `section .text` | `.text` 或 `.section .text` |
| 符号导出 | `global twoSum` | `.global twoSum` |
| 注释 | `; ...` | `# ...` 或 `/* ... */` |

同样的取数动作，两种写法对照：

```nasm
; NASM / Intel
mov     eax, dword [rdi + rcx*4]
```

```asm
# AT&T / GAS
movl    (%rdi,%rcx,4), %eax
```

## 4. 每个文件里的固定写法

- `default rel`：让 `[symbol]` 默认走 RIP 相对寻址，避免 64 位绝对重定位。
- `section .text` / `section .bss`：代码段与未初始化数据段；静态缓冲区常用
  `align 4` + `resd 2`。
- `global <name>`：直接导出 C 符号名，Linux ELF **不加前导下划线**（Windows 才需要 `_foo`）。
- `section .note.GNU-stack noalloc noexec nowrite progbits`：声明不需要可执行栈，
  消除链接器的 “missing .note.GNU-stack section implies executable stack” 告警。

## 5. 调用约定速查（System V AMD64）

| 项目 | 规则 |
|------|------|
| 整数/指针参数 | `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9`（第 7 个起走栈） |
| 返回值 | `rax`（第二返回值 `rdx`） |
| 调用者保存 | `rax`, `rcx`, `rdx`, `rsi`, `rdi`, `r8`–`r11` |
| 被调用者保存 | `rbx`, `rbp`, `r12`–`r15` |
| 栈对齐 | `call` 前 `rsp` 16 字节对齐 |
| 叶函数红区 | 可用 `rsp` 之下 128 字节，不必调整栈指针 |

每个文件头部注释都写明了本题的寄存器映射，例如：

```nasm
; int *twoSum(int *nums, int numsSize, int target, int *returnSize)
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target, rcx = returnSize
```

## 6. 自己复核的方法

```bash
# 语法风格 / 目标架构 / ABI
nasm -f elf64 -o /tmp/t.o problems/0001-two-sum/solution.asm
file /tmp/t.o            # ELF 64-bit LSB relocatable, x86-64, version 1 (SYSV)
objdump -f /tmp/t.o      # architecture: i386:x86-64

# 是否用了 SIMD / 可选扩展指令（无输出即未使用）
rg -i '\b(popcnt|lzcnt|tzcnt|xmm|ymm|zmm|movdqu|movdqa)\b' problems -g '*.asm'
```

## 7. 不要和设计笔记里的 AT&T 示例混淆

`docs/design-notes.md` 中出现的 `__asm__ volatile (...)` 是 GCC **内联汇编**示例，
GCC 内联汇编默认使用 AT&T 语法。它与本仓库 `problems/*/solution.asm` 里的
NASM 独立汇编文件不是一回事：前者嵌在 C 中、由 GCC 处理 `%0`/`%1` 占位符，
后者由 NASM 汇编成 `.o` 再用 `gcc` 链接。本项目实际采用的是后者。