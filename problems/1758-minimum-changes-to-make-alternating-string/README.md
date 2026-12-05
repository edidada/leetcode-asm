# 1758. Minimum Changes To Make Alternating String

[LeetCode](https://leetcode.com/problems/minimum-changes-to-make-alternating-string/)

## 思路

合法的交替字符串只有两种：以 `0` 开头（`0101...`）或以 `1` 开头（`1010...`）。
扫描一遍字符串，统计与 `0101...` 不同的位置数 `k`。长度为 `n` 时，与 `1010...`
不同的位置数恰好是 `n - k`，答案是两者的较小值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
