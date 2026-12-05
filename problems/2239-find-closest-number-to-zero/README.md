# 2239. Find Closest Number to Zero

[LeetCode](https://leetcode.com/problems/find-closest-number-to-zero/)

## 思路

遍历数组，维护绝对值最小的数。若出现绝对值更小的数就更新；绝对值相同时取较大的数，从而保证正数优先。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
