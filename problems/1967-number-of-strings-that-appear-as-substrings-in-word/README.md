# 1967. Number of Strings That Appear as Substrings in Word

[LeetCode](https://leetcode.com/problems/number-of-strings-that-appear-as-substrings-in-word/)

## 思路

对每个模式串，在 `word` 的每个起始位置逐个字符比较，找到一次就计入答案并处理下一个模式串。朴素匹配即可。

## 复杂度

- 时间：O(P · |word| · L)，P 为模式串个数，L 为模式串长度
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
