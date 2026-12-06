# 1753. Maximum Score From Removing Stones

[LeetCode](https://leetcode.com/problems/maximum-score-from-removing-stones/)

## 思路

贪心：每轮从最大的两堆中各取一个石子，得分加一。把三堆排序后从后两堆取即可。
循环直到不足两堆非空。

## 复杂度

- 时间：O(a + b + c)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
