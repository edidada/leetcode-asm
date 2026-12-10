# 1103. Distribute Candies to People（GAS 版）

[LeetCode](https://leetcode.com/problems/distribute-candies-to-people/)

## 思路

按 1,2,3,... 递增发放，剩余不足时全给，用取模映射到人。

## GAS 要点

- divl %esi 取余得到当前接收者下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(candies))
- 空间：O(n)
