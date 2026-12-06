# 1736. Latest Time by Replacing Hidden Digits

[LeetCode](https://leetcode.com/problems/latest-time-by-replacing-hidden-digits/)

## 思路

按 `HH:MM` 从左到右填补 `?`：

- 小时十位先取 `2`；若小时个位已知且大于等于 `4`，则十位只能取 `1`。
- 小时个位：十位为 `2` 时取 `3`（最大 23），否则取 `9`。
- 分钟十位取 `5`，分钟个位取 `9`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
