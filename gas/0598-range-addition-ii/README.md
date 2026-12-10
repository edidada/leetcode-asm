# 598. Range Addition II（GAS 版）

[LeetCode](https://leetcode.com/problems/range-addition-ii/)

## 思路

所有操作的交集是 [0, minA) x [0, minB)，答案为 minA * minB。

## GAS 要点

- 逐行取 ops[i][0]/ops[i][1] 的最小值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)
