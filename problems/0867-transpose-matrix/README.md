# 867. Transpose Matrix

[LeetCode](https://leetcode.com/problems/transpose-matrix/)

## 思路

输出矩阵共 `cols` 行、每行 `rows` 列，遍历原矩阵把 `m[i][j]` 写到 `out[j][i]`。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
