# 1852. Distinct Numbers in Each Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/distinct-numbers-in-each-subarray/)

## 思路

固定长度滑动窗口，配合哈希表维护窗口内每个值的出现次数与不同值个数。

## GAS 要点

- 哈希表用乘法散列加线性探测，槽位表 262144 项；用 used 表区分空槽。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
