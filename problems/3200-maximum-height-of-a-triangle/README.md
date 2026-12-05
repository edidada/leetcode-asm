# 3200. Maximum Height of a Triangle

[LeetCode](https://leetcode.com/problems/maximum-height-of-a-triangle/)

## 思路

分别模拟第一行使用红色和第一行使用蓝色两种情况。第 `h` 行需要 `h` 个对应颜色的球，颜色逐行交替；某一行球不够时停止，两种方案中的较大高度即为答案。

## 复杂度

- 时间：O(sqrt(red + blue))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
