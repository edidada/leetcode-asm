# 1573. Number of Ways to Split a String

[LeetCode](https://leetcode.com/problems/number-of-ways-to-split-a-string/)

## 思路

三段中 1 的数量必须相等。若 1 的总数不能被 3 整除则答案为 0；若总数为 0，
则是在 n-1 个空隙中选 2 个，即 `C(n-1, 2)`。否则每段各有 `part` 个 1：
第一刀可以在第 part 个 1 与其后第一个 1 之间任意选择，第二刀同理，
答案为两个可选位置数之积，对 1e9+7 取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
