# 213. House Robber II

[LeetCode](https://leetcode.com/problems/house-robber-ii/)

## 思路

环形房屋拆成两段线性区间，分别做一次「不能取相邻」的 DP 后取较大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
