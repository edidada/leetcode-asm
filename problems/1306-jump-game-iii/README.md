# 1306. Jump Game III

[LeetCode](https://leetcode.com/problems/jump-game-iii/)

## 思路

把下标看成图上的节点，`i` 与 `i ± arr[i]` 相连（在界内）。从 `start` 出发做 DFS/BFS：

- 访问到 `arr[i] == 0` 的节点即返回 true；
- 用 visited 数组避免重复入栈，保证每个节点最多访问一次。

用显式栈实现，避免深递归。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
