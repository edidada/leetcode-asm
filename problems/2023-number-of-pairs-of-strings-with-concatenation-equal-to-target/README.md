# 2023. Number of Pairs of Strings With Concatenation Equal to Target

[LeetCode](https://leetcode.com/problems/number-of-pairs-of-strings-with-concatenation-equal-to-target/)

## 思路

直接枚举所有有序下标对 `(i, j)` 且 `i != j`。先比较两串长度之和是否等于 target 长度，再逐字符检查拼接结果是否与 target 相同。

## 复杂度

- 时间：O(n² × L)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
