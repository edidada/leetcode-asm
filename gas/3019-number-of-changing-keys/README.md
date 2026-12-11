# 3019. Number of Changing Keys（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-changing-keys/)

## 思路

遍历相邻字符，先把字母统一转成小写再比较；若不同则计数加一。大小写差异不算更换按键。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

