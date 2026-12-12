# 1015. Smallest Integer Divisible by K（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-integer-divisible-by-k/)

## 思路

若 k 含有因子 2 或 5，全 1 的数不可能被整除，返回 -1。否则从余数 0 出发，每加一位就做 `r = (r * 10 + 1) % k`；余数为 0 时的位数就是答案。余数最多 k 种，试满 k 次仍不成就说明无解。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。