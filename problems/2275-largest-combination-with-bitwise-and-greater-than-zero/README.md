# 2275. Largest Combination With Bitwise AND Greater Than Zero

[LeetCode](https://leetcode.com/problems/largest-combination-with-bitwise-and-greater-than-zero/)

## 思路

一组数的按位与大于 0，等价于存在某个二进制位，这组中所有数在该位都是 1。

因此枚举 0 到 30 的每一位，统计候选数中该位为 1 的个数，所有位中的最大值就是最大组合大小。

## 复杂度

- 时间：O(31 · n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
