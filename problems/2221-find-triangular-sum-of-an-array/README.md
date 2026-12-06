# 2221. Find Triangular Sum of an Array

[LeetCode](https://leetcode.com/problems/find-triangular-sum-of-an-array/)

## 思路

按定义模拟：把数组复制到静态缓冲区，每一轮用 `(a[i] + a[i+1]) % 10`
覆盖前一个位置，长度减一，直到只剩一个元素。因为每轮写的下标都小于
读的下标，所以可以原地进行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
