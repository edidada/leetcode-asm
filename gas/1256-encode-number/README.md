# 1256. Encode Number（GAS 版）

[LeetCode](https://leetcode.com/problems/encode-number/)

## 思路

把 num+1 写成二进制，去掉最高位的 1，剩下的比特串就是答案。

## GAS 要点

- 先倍增找到最高位掩码，再逐位 setne 生成字符。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)
