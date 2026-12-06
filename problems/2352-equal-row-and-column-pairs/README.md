# 2352. Equal Row and Column Pairs

[LeetCode](https://leetcode.com/problems/equal-row-and-column-pairs/)

## 思路

枚举所有行 `r` 和列 `c`，逐元素比较 `grid[r][k]` 与 `grid[k][c]`。全部相等则这一对行/列匹配，答案加一。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
