# 2914. Minimum Number of Changes to Make Binary String Beautiful（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-changes-to-make-binary-string-beautiful/)

## 思路

长度为偶数的二进制字符串是美丽的，当且仅当它可以切成若干长度为偶数的块，且每块内 0 和 1 的个数相等。按两个字符一组划分，每组若两个字符不同就需要修改一次，把不同的都改掉后每组都是 `00` 或 `11`，满足条件。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

