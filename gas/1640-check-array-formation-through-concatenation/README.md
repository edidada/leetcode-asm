# 1640. Check Array Formation Through Concatenation（GAS 版）

[LeetCode](https://leetcode.com/problems/check-array-formation-through-concatenation/)

## 思路

依次处理 arr：找到首元素匹配的 piece，验证后续元素连续相同后跳过整段。

## GAS 要点

- 找不到匹配或长度越界都判否；全部覆盖则返回真。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * pieces)
- 空间：O(1)
