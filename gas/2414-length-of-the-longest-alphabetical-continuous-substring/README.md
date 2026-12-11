# 2414. Length of the Longest Alphabetical Continuous Substring（GAS 版）

[LeetCode](https://leetcode.com/problems/length-of-the-longest-alphabetical-continuous-substring/)

## 思路

顺序扫描字符串：若当前字符恰好等于前一个字符加一，则当前连续长度加一；否则重置为 1。全程维护最大长度。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

