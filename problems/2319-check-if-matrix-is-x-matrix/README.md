# 2319. Check if Matrix Is an X-Matrix

[LeetCode](https://leetcode.com/problems/check-if-matrix-is-x-matrix/)

## 思路

遍历整个矩阵。若位置在主对角线（`r == c`）或副对角线（`r + c == n - 1`）上，值必须非零；否则值必须为零。发现任一不满足的情况立即返回 `false`。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
