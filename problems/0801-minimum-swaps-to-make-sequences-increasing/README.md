# 801. Minimum Swaps To Make Sequences Increasing

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-make-sequences-increasing/)

## 思路

线性 DP，两个状态：`keep` 表示当前位置不交换时的最小交换次数，`swap` 表示当前位置交换时的最小交换次数。转移分两种合法情况：同位置元素本来就有序（`keep'=keep, swap'=swap+1`），或交叉也有序（`keep'=swap, swap'=keep+1`），两者取小。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
