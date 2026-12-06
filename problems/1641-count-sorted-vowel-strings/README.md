# 1641. Count Sorted Vowel Strings

[LeetCode](https://leetcode.com/problems/count-sorted-vowel-strings/)

## 思路

设五种元音分别被选择 `c1..c5` 次，则 `c1 + ... + c5 = n`，且顺序唯一
确定（非递减）。由隔板法，方案数为 `C(n+4, 4)`，直接展开成乘积除以 24。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
