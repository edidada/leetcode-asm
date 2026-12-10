# 997. Find the Town Judge（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-town-judge/)

## 思路

法官的入度减出度恰为 n-1。

## GAS 要点

- 信任关系数组元素是二元组，用 movl 0/4 位移取两端点。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+e)
- 空间：O(n)
