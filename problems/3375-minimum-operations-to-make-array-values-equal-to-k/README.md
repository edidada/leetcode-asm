# 3375. Minimum Operations to Make Array Values Equal to K

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-values-equal-to-k/)

## 思路

若存在小于 k 的元素则无解，返回 -1。否则每次操作可以消去一个
大于 k 的不同数值，答案为大于 k 的不同元素个数。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
