# 2825. Make String a Subsequence Using Cyclic Increments

[LeetCode](https://leetcode.com/problems/make-string-a-subsequence-using-cyclic-increments/)

## 思路

`str1` 中的每个字符可以保持不变，也可以循环加一（`'z'` 变成 `'a'`）。用两个指针分别扫描 `str1` 和 `str2`：当前字符能匹配 `str2` 的当前字符时匹配成功，`str2` 指针后移；无论是否匹配，`str1` 指针都后移。若 `str2` 扫描完则返回 true。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
