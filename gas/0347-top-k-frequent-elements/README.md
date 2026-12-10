# 347. Top K Frequent Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/top-k-frequent-elements/)

## 思路

开放寻址哈希统计频次，再按频次做 k 轮选择。

## GAS 要点

- 散列用 imull 乘法取高位；rep stosb 清空占用位图。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n + k*m)
- 空间：O(n)
