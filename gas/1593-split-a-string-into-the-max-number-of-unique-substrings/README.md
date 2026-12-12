# 1593. Split a String Into the Max Number of Unique Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/split-a-string-into-the-max-number-of-unique-substrings/)

## 思路

字符串长度不超过 16，直接回溯：从当前位置枚举切点，若该子串没出现过就加入集合、递归、回溯。

子串用"起止下标数组 + 逐字符比较"判重，避免动态分配。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n · n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
