# 1002. Find Common Characters

[LeetCode](https://leetcode.com/problems/find-common-characters/)

## 思路

统计每个单词里 26 个字母的出现次数，逐个字母对所有单词取最小值，就是公共字符的重数；再按重数展开成单字符字符串。

## 复杂度

- 时间：O(n * L)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
