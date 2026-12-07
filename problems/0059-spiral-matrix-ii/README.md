# 59. Spiral Matrix II

[LeetCode](https://leetcode.com/problems/spiral-matrix-ii/)

## 思路

与螺旋遍历同样的边界收缩，只是按 1..n^2 顺序填数，结果以展平的 n*n 数组返回。

## 复杂度

- 时间：O(n^2)
- 空间：O(1) 额外

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
