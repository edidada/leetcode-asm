# 1806. Minimum Number of Operations to Reinitialize a Permutation

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-reinitialize-a-permutation/)

## 思路

从恒等排列开始，按照规则反复计算新排列：

- 偶数下标 `i`：新值来自旧排列的 `i / 2`
- 奇数下标 `i`：新值来自旧排列的 `n / 2 + (i - 1) / 2`

每轮结束后检查是否再次成为恒等排列，并统计操作次数。这里用两个静态数组交替保存当前排列和下一轮排列。

## 复杂度

- 时间：O(n·P)，P 为回到恒等排列所需操作次数
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
