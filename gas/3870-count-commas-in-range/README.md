# 3870. Count Commas in Range（GAS 版）

[LeetCode](https://leetcode.com/problems/count-commas-in-range/)

## 思路

按层计数：每个 ≥10³ 的数贡献 1 个逗号、每个 ≥10⁶ 的数再贡献 1 个……因此逐层累加 `n - 10^(3k) + 1` 直到阈值超过 `n`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
