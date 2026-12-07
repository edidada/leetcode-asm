# 397. Integer Replacement

[LeetCode](https://leetcode.com/problems/integer-replacement/)

## 思路

贪心 + 位运算：偶数直接右移；奇数时若 `n==3` 或 `n%4==1` 则减一，否则加一（加一可连续右移两次，更优）。用 64 位保存 n，避免 `2^31-1` 加一溢出。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
