# 2501. Longest Square Streak in an Array

[LeetCode](https://leetcode.com/problems/longest-square-streak-in-an-array/)

## 思路

用一个布尔数组标记所有出现过的值。枚举每个值作为链的起点，不断平方：

- 若平方结果超过上界或未出现过，则链结束；
- 否则链长加一，继续。

记录最长链长。题目要求链长至少为 2，否则返回 -1。

## 复杂度

- 时间：O(n log log V)，V 为值域
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
