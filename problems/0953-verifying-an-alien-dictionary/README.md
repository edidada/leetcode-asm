# 953. Verifying an Alien Dictionary

[LeetCode](https://leetcode.com/problems/verifying-an-alien-dictionary/)

## 思路

把 order 展开成 26 个字母的排名表；对相邻两个单词逐字符比较，首个不同字符看排名大小，前缀情况则要求短词在前。

## 复杂度

- 时间：O(total chars)
- 空间：O(26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
