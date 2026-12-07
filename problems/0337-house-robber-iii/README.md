# 337. House Robber III

[LeetCode](https://leetcode.com/problems/house-robber-iii/)

## 思路

树形 DP：每棵子树返回「不抢本结点的最大值」和「抢本结点的值」，父结点据此决策。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
