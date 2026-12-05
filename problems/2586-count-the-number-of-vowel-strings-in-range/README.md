# 2586. Count the Number of Vowel Strings in Range

[LeetCode](https://leetcode.com/problems/count-the-number-of-vowel-strings-in-range/)

## 思路

遍历下标 `left` 到 `right` 的单词：检查首字符是否为元音；再扫描到字符串末尾，检查尾字符是否为元音。两个条件都满足则计数加一。元音判断使用 26 项查找表。

## 复杂度

- 时间：O(k)，k 为区间内单词总长度
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
