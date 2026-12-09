# 804. Unique Morse Code Words

[LeetCode](https://leetcode.com/problems/unique-morse-code-words/)

## 思路

查表把每个单词逐字母译成摩斯串，得到的串依次与已收录的串比较，未出现过就追加并计数，最终计数即不同变换数。

## 复杂度

- 时间：O(sum of code lengths * distinct)
- 空间：O(total chars)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
