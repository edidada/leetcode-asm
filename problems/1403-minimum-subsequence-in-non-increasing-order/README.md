# 1403. Minimum Subsequence in Non-Increasing Order

[LeetCode](https://leetcode.com/problems/minimum-subsequence-in-non-increasing-order/)

## 思路

将数组降序排序。要使子序列元素和大于剩余元素之和，且长度最短，只需从最大的元素开始依次取前缀，直到前缀和的两倍严格大于总和。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
