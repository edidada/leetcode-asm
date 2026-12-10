# 560. Subarray Sum Equals K（GAS 版）

[LeetCode](https://leetcode.com/problems/subarray-sum-equals-k/)

## 思路

前缀和 + 哈希计数：累加出现过 prefix - k 的次数。

## GAS 要点

- 2^19 槽位开放寻址，散列用 imull 乘法取高位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
