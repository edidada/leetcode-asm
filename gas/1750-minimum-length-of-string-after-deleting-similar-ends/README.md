# 1750. Minimum Length of String After Deleting Similar Ends（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-length-of-string-after-deleting-similar-ends/)

## 思路

双指针从两端删除相同字符，直到两端字符不同或指针相遇。

## GAS 要点

- 内层两个循环分别推进左右指针，遇到不同字符就回到外层重新比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
