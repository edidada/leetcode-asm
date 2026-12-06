# 1497. Check If Array Pairs Are Divisible by k

[LeetCode](https://leetcode.com/problems/check-if-array-pairs-are-divisible-by-k/)

## 思路

对每个元素取模 k 并统计余数。两个数之和能被 k 整除当且仅当余数互补：
余数 0 和（k 为偶数时的）k/2 必须出现偶数次，其余余数 r 的个数要与 k-r 相等。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
