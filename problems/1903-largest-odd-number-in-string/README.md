# 1903. Largest Odd Number in String

[LeetCode](https://leetcode.com/problems/largest-odd-number-in-string/)

## 思路

一个数是否为奇数只取决于最后一位。为了让数值最大，应保留尽可能长的前缀，因此从
右向左找最靠后的奇数字符，把它后面的字符全部截断（写入 `'\0'`）即可。字符串中
没有奇数位时返回空串。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
