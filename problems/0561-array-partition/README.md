# 561. Array Partition

[LeetCode](https://leetcode.com/problems/array-partition/)

## 思路

计数排序后取每对中较小的一个（即排序后下标为偶数的元素）。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
