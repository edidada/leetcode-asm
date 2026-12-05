# 492. Construct the Rectangle

[LeetCode](https://leetcode.com/problems/construct-the-rectangle/)

## 思路

从 floor(sqrt(area)) 向下找第一个能整除 area 的宽度。

## 复杂度

- 时间：O(sqrt(area))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
