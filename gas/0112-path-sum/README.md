# 112. Path Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/path-sum/)

## 思路

递归时把 targetSum 减去当前结点值，到叶子判断剩余值。

## GAS 要点

- 叶子用 sete %al + movzbl 生成 bool 返回值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
