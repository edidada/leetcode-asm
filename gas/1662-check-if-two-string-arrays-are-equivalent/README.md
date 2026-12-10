# 1662. Check If Two String Arrays are Equivalent（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-two-string-arrays-are-equivalent/)

## 思路

把两个字符串数组分别拼接到静态缓冲区，再逐字节比较。

## GAS 要点

- 拼接后补终止符；比较时同时检查结束符即可判断整体相等。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(n+m)
