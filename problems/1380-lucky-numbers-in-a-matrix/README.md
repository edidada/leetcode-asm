# 1380. Lucky Numbers in a Matrix

[LeetCode](https://leetcode.com/problems/lucky-numbers-in-a-matrix/)

## 思路

分别统计每一行的最小值和每一列的最大值，然后遍历矩阵，收集同时等于所在行最小值和所在列最大值的元素。

## 复杂度

- 时间：O(m·n)
- 空间：O(m + n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
