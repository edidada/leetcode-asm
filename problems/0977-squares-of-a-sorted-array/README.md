# 977. Squares of a Sorted Array

[LeetCode](https://leetcode.com/problems/squares-of-a-sorted-array/)

## 思路

输入已排序，平方后的最大值一定在两端；双指针从两端取较大平方，从结果末尾向前填。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
