# 1238. Circular Permutation in Binary Representation（GAS 版）

[LeetCode](https://leetcode.com/problems/circular-permutation-in-binary-representation/)

## 思路

格雷码 `g(i) = i ^ (i >> 1)` 天然满足相邻两项只差一位，且首尾 `g(0)=0`、`g(2^n-1)` 也恰好差一位，构成环。

把每一项再异或 `start`，整体平移后仍保持「相邻差一位」的性质，并且首项正好等于 `start`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n)
- 空间：O(2^n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
