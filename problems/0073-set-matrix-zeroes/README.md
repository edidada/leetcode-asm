# 73. Set Matrix Zeroes

[LeetCode](https://leetcode.com/problems/set-matrix-zeroes/)

## 思路

用第一行和第一列当标记位，另用两个标志记录首行/首列本身是否需要清零，最后统一处理。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
