# 3557. Find Maximum Number of Non-Intersecting Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/find-maximum-number-of-non-intersecting-substrings/)

## 思路

从左到右扫描字符串，维护每个字母最近一次出现的位置。遇到长度至少为 4、首尾字母相同的子串时立即选取它：结束得越早，留给后面的空间越大。选取后清空所有记录，使后续子串与已选子串互不相交。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个字母的位置表）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
