# 1725. Number of Rectangles That Can Form the Largest Square

[LeetCode](https://leetcode.com/problems/number-of-rectangles-that-can-form-the-largest-square/)

## 思路

一个 `w × h` 的矩形能切出的最大正方形边长为 `min(w, h)`。遍历所有矩形，维护最大边长以及该边长出现的次数；遇到更大的边长时把计数重置为 1，相等时计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
