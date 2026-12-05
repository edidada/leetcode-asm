# 125. Valid Palindrome

[LeetCode](https://leetcode.com/problems/valid-palindrome/)

## 思路

双指针跳过非字母数字字符，大写转小写后比较；C 符号命名为 isPalindromeString。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
