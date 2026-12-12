# 832. Flipping an Image

[LeetCode](https://leetcode.com/problems/flipping-an-image/)

## 思路

按 `out[i][j] = 1 - image[i][n-1-j]` 一次遍历完成"水平翻转 + 取反"，输出行与列大小信息一并填好。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
