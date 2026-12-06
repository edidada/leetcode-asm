# 2240. Number of Ways to Buy Pens and Pencils

[LeetCode](https://leetcode.com/problems/number-of-ways-to-buy-pens-and-pencils/)

## 思路

枚举买笔的数量 `i`（`0 <= i <= total / cost1`），剩下的钱可以买
`0..rest / cost2` 支铅笔，共 `rest / cost2 + 1` 种方案。把每个 `i` 的
方案数累加即可。答案用 64 位保存。

## 复杂度

- 时间：O(total / cost1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
