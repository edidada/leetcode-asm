# 1562. Find Latest Group of Size M（GAS 版）

[LeetCode](https://leetcode.com/problems/find-latest-group-of-size-m/)

## 思路

逐步激活位置，用并查集维护连续活跃区间：

- 激活 `p`：`parent[p] = p`、`size = 1`，长度 1 的区间数加一；
- 分别尝试与左、右活跃邻居合并：先把两个长度在计数数组里减一，合并后新长度计数加一；
- 每步结束后若"长度恰为 m 的区间数"大于 0，就把答案更新为当前步号。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n α(n))
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
