# 22. Generate Parentheses

[LeetCode](https://leetcode.com/problems/generate-parentheses/)

## 思路

回溯。`gen_rec(open, close, depth)`：深度到 `2n` 就把 `gen_path` 里的路径 `malloc(2n+1)` 拷出来存进结果；否则先尝试放 `'('`（`open < n`），再尝试放 `')'`（`close < open`），因此结果是字典序。

结果指针数组（4096 项）与列宽都用 `.bss` 静态区，只有每个字符串是 `malloc` 的 —— `n <= 8` 时最多 1430 个结果，容量足够。递归里的 `malloc` 调用前保持 `rsp` 16 字节对齐（3 个 `push` 后天然对齐）。

## 复杂度

- 时间：O(第 n 个卡特兰数 × n)
- 空间：O(n) 递归深度 + 输出

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（n = 1..8 与参考枚举逐项比对，并校验括号合法性）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
