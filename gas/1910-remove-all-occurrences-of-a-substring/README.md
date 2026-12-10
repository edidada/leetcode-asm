# 1910. Remove All Occurrences of a Substring（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-all-occurrences-of-a-substring/)

## 思路

把字符串复制到缓冲区，反复查找最左侧匹配并把后续内容左移覆盖，直到不存在匹配。

## GAS 要点

- 每次匹配后从头重新扫描；左移用逐字节搬运直到终止符。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
