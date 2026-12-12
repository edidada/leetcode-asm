# 1466. Reorder Routes to Make All Paths Lead to the City Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/reorder-routes-to-make-all-paths-lead-to-the-city-zero/)

## 思路

所有道路构成一棵树。建双向邻接表，每条弧记录它是否为原始方向（`flag = 1` 表示这条弧的方向与输入一致）。

从城市 `0` 出发 BFS：

- 对每条待走的弧 `u -> v`，若它是原始方向，说明这条路背离了 `0`，必须反向，答案加一；
- 之后把 `v` 入队继续扩展。

因为树没有环，BFS 遍历一次即可统计所有需要反向的边。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

实现细节：`head/to/nxt/flag` 用静态数组，`n ≤ 5e4`、边数 `2(n-1)`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
