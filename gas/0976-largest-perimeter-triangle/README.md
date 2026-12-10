# 976. Largest Perimeter Triangle（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-perimeter-triangle/)

## 思路

升序排序后从末尾枚举三元组，第一个满足两边之和大于第三边者即最大周长。

## GAS 要点

- 插入排序辅助例程，三元素用 -4/-8 位移读取。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
