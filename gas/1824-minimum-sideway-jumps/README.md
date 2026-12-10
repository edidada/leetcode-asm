# 1824. Minimum Sideway Jumps（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-sideway-jumps/)

## 思路

三车道 DP，遇到障碍先把该车道置为无穷，再在未阻塞车道上做两次侧跳松弛。

## GAS 要点

- 状态放在栈上 3 个 int；两次松弛足以把最小值传播到三条车道。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
