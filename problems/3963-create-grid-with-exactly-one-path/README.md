# 3963. Create Grid With Exactly One Path

[LeetCode](https://leetcode.com/problems/create-grid-with-exactly-one-path/)

## 思路

按行构造：第 0 行除最后一列全是空地、最后一列放墙；第 1 行只在最后两列留空；再往下的行只在最后一列留空。这样从左上到右下只有沿最下行、最后一列那一条折线通路。若只有一行或一列则整行整列全空。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
