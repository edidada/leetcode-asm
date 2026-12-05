# 1582. Special Positions in a Binary Matrix

[LeetCode](https://leetcode.com/problems/special-positions-in-a-binary-matrix/)

## 思路

先遍历矩阵，统计每一行与每一列中 1 的个数；再遍历所有值为 1 的位置，若其所在行和所在列的和都恰好为 1，则该位置为特殊位置，计数加一。

## 复杂度

- 时间：O(rows × cols)
- 空间：O(rows + cols)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
