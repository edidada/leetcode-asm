# 2586. Count the Number of Vowel Strings in Range（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-vowel-strings-in-range/)

## 思路

遍历下标 `left` 到 `right` 的单词：检查首字符是否为元音；再扫描到字符串末尾，检查尾字符是否为元音。两个条件都满足则计数加一。元音判断使用 26 项查找表。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)，k 为区间内单词总长度
- 空间：O(1)

