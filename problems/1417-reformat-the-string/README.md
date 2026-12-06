# 1417. Reformat The String

[LeetCode](https://leetcode.com/problems/reformat-the-string/)

## 思路

分别统计字母和数字的个数。若两者数量之差大于 1，则不存在合法的交替排列，返回空串；否则让数量较多的一类排在前面，按奇偶位置交替写入字符。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
