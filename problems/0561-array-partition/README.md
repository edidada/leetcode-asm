# 561. Array Partition

[LeetCode](https://leetcode.com/problems/array-partition/)

## 思路

排序后相邻两数配对，每对取较小值即偶数下标元素，求和得到最大总和。

## 复杂度

- 时间 O(n log n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
