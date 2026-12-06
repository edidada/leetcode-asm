# 3643. Flip Square Submatrix Vertically

[LeetCode](https://leetcode.com/problems/flip-square-submatrix-vertically/)

## 思路

在以 (x, y) 为左上角、边长 k 的子矩阵内，把第 t 行与第 k-1-t 行的对应区间元素互换。

## 复杂度

- 时间：O(k^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
