# 441. Arranging Coins

[LeetCode](https://leetcode.com/problems/arranging-coins/)

## 思路

答案是最大的 k 满足 k(k+1)/2 <= n，直接二分；乘积用 64 位寄存器避免 int 溢出。

## 复杂度

- 时间 O(log n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
