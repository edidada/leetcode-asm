# 3228. Maximum Number of Operations to Move Ones to the End（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-operations-to-move-ones-to-the-end/)

## 思路

一次操作让一个 1 跨过它右侧的整段连续 0。因此对每一段连续的 0，在它结束时（下一个字符为 1 或到达末尾），此前出现过的每个 1 都能贡献一次操作。累加所有 0 段之前 1 的数量即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
