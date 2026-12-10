# 1929. Concatenation of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/concatenation-of-array/)

## 思路

result[i] 与 result[i+n] 都等于 nums[i]，一次循环写两处。

## GAS 要点

- 返回长度为 2n；缓冲区预分配 2000 项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
