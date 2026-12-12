# 1306. Jump Game III（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game-iii/)

## 思路

把下标看成图上的节点，`i` 与 `i ± arr[i]` 相连（在界内）。从 `start` 出发做 DFS/BFS：

- 访问到 `arr[i] == 0` 的节点即返回 true；
- 用 visited 数组避免重复入栈，保证每个节点最多访问一次。

用显式栈实现，避免深递归。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
