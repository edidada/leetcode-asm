# 1012. Numbers With Repeated Digits

[LeetCode](https://leetcode.com/problems/numbers-with-repeated-digits/)

## 思路

反过来数「各位数字互不相同」的数，再用 `n` 减掉。先按长度统计：长度 `l < L` 时首位 9 种选择，其余位从剩下 9 个数字里排列，即 `9 * P(9, l-1)`。再对长度恰好为 `L` 的数逐位枚举：当前位可选比 n 对应位小的未用数字，后面的位从剩余可用数字里任意排列；若当前位已被用过就截断。

## 复杂度

- 时间：O(log n · 10)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。