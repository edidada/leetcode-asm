# 2614. Prime In Diagonal

[LeetCode](https://leetcode.com/problems/prime-in-diagonal/)

## 思路

遍历两条对角线：主对角线取 `nums[i][i]`，副对角线取 `nums[i][n - 1 - i]`。对每个元素用 2 到 √x 的试除法判断是否为素数，并维护最大值。

## 复杂度

- 时间：O(n√V)，V 为矩阵元素最大值
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
