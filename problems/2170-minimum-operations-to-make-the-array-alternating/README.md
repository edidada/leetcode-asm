# 2170. Minimum Operations to Make the Array Alternating

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-array-alternating/)

## 思路

最终数组的偶数下标必须全部等于某个值 `X`，奇数下标必须全部等于另一个值 `Y`，且 `X != Y`。分别统计偶数下标和奇数下标上各值的出现次数，并找出各自出现最多的两个值。

- 若两边的第一名不同，直接保留两个第一名；
- 若相同，则要么把偶数边改成它的第二名，要么把奇数边改成它的第二名，取代价较小者。

## 复杂度

- 时间：O(n + V)，`V = 100001`
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
