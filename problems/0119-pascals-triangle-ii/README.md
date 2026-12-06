# 119. Pascal's Triangle II

[LeetCode](https://leetcode.com/problems/pascals-triangle-ii/)

## 思路

同一块静态缓冲上逐行原地滚动：先补行尾 1，再从后往前累加左上角的值。

## 复杂度

- 时间：O(k^2)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
