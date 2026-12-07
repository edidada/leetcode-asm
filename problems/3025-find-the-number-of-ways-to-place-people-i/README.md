# 3025. Find the Number of Ways to Place People I

[LeetCode](https://leetcode.com/problems/find-the-number-of-ways-to-place-people-i/)

## 思路

枚举 Alice 和 Bob 两个点，要求 Alice 在左上、Bob 在右下，即 `xi <= xj` 且 `yi >= yj`。然后枚举所有其他点，只要有一个点落在两人形成的闭矩形内，这个点对就不合法。三重循环，复杂度 O(n^3)。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
