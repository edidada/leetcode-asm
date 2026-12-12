# 3579. Minimum Steps to Convert String with Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-steps-to-convert-string-with-operations/)

## 思路

把 `word1` 切分成若干连续子串，各自独立处理。`calc(l, r, rev)` 统计区间内不匹配的字符对：若同时存在 `(a,b)` 与 `(b,a)`，一次交换可修复两个位置，其余不匹配位置各需一次替换。枚举最后一段的起点做 DP，并比较「不翻转」与「翻转一次再加内部操作」两种代价。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(n + 26²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
