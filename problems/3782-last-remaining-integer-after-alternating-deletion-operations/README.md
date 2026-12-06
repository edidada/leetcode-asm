# 3782. Last Remaining Integer After Alternating Deletion Operations

[LeetCode](https://leetcode.com/problems/last-remaining-integer-after-alternating-deletion-operations/)

## 思路

用首项、步长、长度模拟：从右删且长度为偶数时首项前进一格，从左删时首项不变，长度每次减半。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
