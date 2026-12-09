# 3833. Count Dominant Indices

[LeetCode](https://leetcode.com/problems/count-dominant-indices/)

## 思路

从右往左扫，维护后缀元素之和与个数；用 `nums[i] * cnt > sum` 判定严格大于平均值，最右元素天然不算（个数为 0 不参与）。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
