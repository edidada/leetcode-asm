# 1876. Substrings of Size Three with Distinct Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/substrings-of-size-three-with-distinct-characters/)

## 思路

枚举每个长度为 3 的窗口，检查三个字符是否互不相同。

## GAS 要点

- 先判断三个字符都非终止符，再两两比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
