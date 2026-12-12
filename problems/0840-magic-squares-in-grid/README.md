# 840. Magic Squares In Grid

[LeetCode](https://leetcode.com/problems/magic-squares-in-grid/)

## 思路

枚举每个 3x3 子方阵：先把 9 个数判为 1..9 且互不相同，再逐条检查 3 行、3 列、2 条对角线的和都为 15。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
