# 747. Largest Number At Least Twice of Others

[LeetCode](https://leetcode.com/problems/largest-number-at-least-twice-of-others/)

## 思路

维护最大值、次大值和最大值的下标，最后比较 2 * 次大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
