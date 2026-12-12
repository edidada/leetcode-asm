# 3503. Longest Palindrome After Substring Concatenation I（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-palindrome-after-substring-concatenation-i/)

## 思路

字符串长度不超过 30，直接枚举：

- `s` 的每个子串（可以为空）；
- `t` 的每个子串（可以为空）；

拼接后逐字符判断是否回文，记录最大长度。总组合数约为 `(n(n+1)/2) * (m(m+1)/2)`，在本题限制下很小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² m² (n+m))
- 空间：O(n+m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
