# 2640. Find the Score of All Prefixes of an Array

[LeetCode](https://leetcode.com/problems/find-the-score-of-all-prefixes-of-an-array/)

## 思路

扫描数组，维护前缀最大值 `mx`。当前位置的 `convert[i] = nums[i] + mx`，把 `convert[i]` 累加到总分并写入结果。使用 64 位累加避免溢出。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
