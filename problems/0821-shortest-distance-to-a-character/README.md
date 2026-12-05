# 821. Shortest Distance to a Character

[LeetCode](https://leetcode.com/problems/shortest-distance-to-a-character/)

## 思路

先从左向右记录最近目标字符距离，再从右向左取更小值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
