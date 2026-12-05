# 2696. Minimum String Length After Removing Substrings

[LeetCode](https://leetcode.com/problems/minimum-string-length-after-removing-substrings/)

## 思路

用栈保存尚未被消除的字符。逐个扫描字符：若当前字符与栈顶能组成 "AB" 或 "CD"，就弹出栈顶；否则把当前字符入栈。最终栈中字符数量即为最小长度。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
