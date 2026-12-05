# 2413. Smallest Even Multiple

[LeetCode](https://leetcode.com/problems/smallest-even-multiple/)

## 思路

要求同时是 `n` 的倍数和 2 的倍数。若 `n` 本身是偶数，最小公倍数就是 `n`；否则为 `2n`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
