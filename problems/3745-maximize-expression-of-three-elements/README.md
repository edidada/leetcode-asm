# 3745. Maximize Expression of Three Elements

[LeetCode](https://leetcode.com/problems/maximize-expression-of-three-elements/)

## 思路

要让 `a + b - c` 最大，应让 `a`、`b` 取数组中最大的两个元素，让 `c` 取数组中最小的元素。一次遍历同时维护最大值、次大值和最小值即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
