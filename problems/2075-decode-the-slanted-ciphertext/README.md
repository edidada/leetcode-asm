# 2075. Decode the Slanted Ciphertext

[LeetCode](https://leetcode.com/problems/decode-the-slanted-ciphertext/)

## 思路

`encodedText` 是按行存储的 `rows × cols` 矩阵。从第一行的每一列出发，沿右下方向读取对角线即可还原原文；最后去掉末尾用于填充的空格。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
