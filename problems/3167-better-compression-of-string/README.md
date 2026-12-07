# 3167. Better Compression of String

[LeetCode](https://leetcode.com/problems/better-compression-of-string/)

## 思路

解析每个“字母 + 数字”段，累加 26 个字母的计数，再按字母序输出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动
