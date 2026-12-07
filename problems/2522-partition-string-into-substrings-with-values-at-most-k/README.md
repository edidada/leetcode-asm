# 2522. Partition String Into Substrings With Values at Most K

[LeetCode](https://leetcode.com/problems/partition-string-into-substrings-with-values-at-most-k/)

## 思路

贪心划分：从左向右尽量延长当前子串，只要其数值不超过 `k` 就继续纳入下一位；
一旦会超过 `k`，就在此之前切分，当前位作为新子串的开头。

如果某一位数字本身大于 `k`，任何子串都无法包含它，直接返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
