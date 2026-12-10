# 1471. The k Strongest Values in an Array

[LeetCode](https://leetcode.com/problems/the-k-strongest-values-in-an-array/)

## 思路

排序后取中心 m=arr[(n-1)/2]；用双指针从有序数组两端各取一个候选，比较 |v-m|，大者先出，相等时取数值更大的右端。连续取 k 次即得答案，顺序任意。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
