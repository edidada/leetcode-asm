# 953. Verifying an Alien Dictionary

[LeetCode](https://leetcode.com/problems/verifying-an-alien-dictionary/)

## 思路

先用 `order` 建一张 256 字节的字符排名表，再逐对比较相邻单词：遇到第一个不同字符时比较排名，若某个单词提前结束则短的更小。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
