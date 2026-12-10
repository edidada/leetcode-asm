# 1486. XOR Operation in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/xor-operation-in-an-array/)

## 思路

构造 nums[i] = start + 2*i，把所有元素异或起来。

## GAS 要点

- leal 用基址加变址一次算出 start + 2*i。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
