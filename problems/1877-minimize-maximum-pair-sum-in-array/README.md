# 1877. Minimize Maximum Pair Sum in Array

[LeetCode](https://leetcode.com/problems/minimize-maximum-pair-sum-in-array/)

## 思路

将数组升序排序，然后让最小值与最大值配对、次小值与次大值配对。这样可以
避免大值与大值相加；所有配对和中最大的那个就是最小化的最大配对和。

排序使用原地堆排序，O(n log n)。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
