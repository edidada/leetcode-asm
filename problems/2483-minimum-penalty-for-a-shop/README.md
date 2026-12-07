# 2483. Minimum Penalty for a Shop

[LeetCode](https://leetcode.com/problems/minimum-penalty-for-a-shop/)

## 思路

枚举关门时刻 `j`。惩罚为：

- 在 `j` 之前到店却没有顾客的时刻（`'N'`）数量；
- 在 `j` 及之后仍有顾客到店（`'Y'`）的数量。

预处理总 `'Y'` 数作为初始后缀，从左到右扫描，经过 `'Y'` 时后缀减一，
经过 `'N'` 时前缀加一。取惩罚最小的最早时刻。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
