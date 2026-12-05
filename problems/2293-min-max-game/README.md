# 2293. Min Max Game

[LeetCode](https://leetcode.com/problems/min-max-game/)

## 思路

直接原地模拟。每一轮把数组长度减半：新数组中偶数下标取相邻两数的较小值，奇数下标取较大值。重复直到只剩一个元素。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
