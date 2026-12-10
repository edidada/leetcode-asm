# 969. Pancake Sorting

[LeetCode](https://leetcode.com/problems/pancake-sorting/)

## 思路

从当前规模 n 递减到 2：找到 `[0, n)` 中最大值的下标 i，若 i 不是首位就翻 i+1 把它送到最前，再翻 n 把最大值固定到末尾；记录每次翻转的长度。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
