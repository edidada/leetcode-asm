# 1523. Count Odd Numbers in an Interval Range

[LeetCode](https://leetcode.com/problems/count-odd-numbers-in-an-interval-range/)

## 思路

`[0, x]` 中奇数的个数为 `(x + 1) / 2`。因此 `[low, high]` 中奇数个数等于 `(high + 1) / 2 - low / 2`，直接用整数除法即可。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
