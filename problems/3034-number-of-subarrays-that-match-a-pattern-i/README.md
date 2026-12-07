# 3034. Number of Subarrays That Match a Pattern I

[LeetCode](https://leetcode.com/problems/number-of-subarrays-that-match-a-pattern-i/)

## 思路

枚举每个长度为 `patternSize + 1` 的子数组，计算相邻元素差值的符号（`-1`、`0`、`1`），与 `pattern` 逐项比较，全部相同则答案加一。

## 复杂度

- 时间：O(n * m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
