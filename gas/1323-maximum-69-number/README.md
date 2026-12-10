# 1323. Maximum 69 Number（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-69-number/)

## 思路

把最高位的 6 改成 9 即可得到最大值；没有 6 就返回原数。

## GAS 要点

- 先把各位数字按低位到高位压栈，再从低位扫描，最后一次命中的就是最高位的 6。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)
