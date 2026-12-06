# 1668. Maximum Repeating Substring

[LeetCode](https://leetcode.com/problems/maximum-repeating-substring/)

## 思路

枚举 `sequence` 的每个起点，尝试匹配 `word`，若匹配成功就继续向后检查下一个 `word`，统计能连续重复的次数，取所有起点中的最大值。

## 复杂度

- 时间：O(n²·L)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
