# 3000. Maximum Area of Longest Diagonal Rectangle

[LeetCode](https://leetcode.com/problems/maximum-area-of-longest-diagonal-rectangle/)

## 思路

矩形对角线平方为 `w² + h²`。遍历所有矩形，优先保留对角线平方最大的；若对角线平方相同，则保留面积 `w * h` 更大的。全程用整数运算，避免浮点误差。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
