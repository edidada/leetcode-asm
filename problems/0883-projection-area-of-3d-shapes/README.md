# 883. Projection Area of 3D Shapes

[LeetCode](https://leetcode.com/problems/projection-area-of-3d-shapes/)

## 思路

俯视图统计非零格子数；正视图是每行最大值之和；侧视图是每列最大值之和，三者相加。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
