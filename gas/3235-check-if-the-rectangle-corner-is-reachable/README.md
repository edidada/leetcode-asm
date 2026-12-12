# 3235. Check if the Rectangle Corner Is Reachable（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-the-rectangle-corner-is-reachable/)

## 思路

矩形边界由两条从 `(0,0)` 到 `(X,Y)` 的弧组成：`left + top` 和
`right + bottom`。两个角不连通，当且仅当存在一条由相交（或相切）圆盘
组成的屏障链，把这两条弧连起来。

用并查集处理：

- 增加两个虚拟节点：`n` 代表 `left/top`，`n+1` 代表 `right/bottom`；
- 圆与 `left/top` 有交（`x - r <= 0` 或 `y + r >= Y`）就并入 `n`；
- 圆与 `right/bottom` 有交（`x + r >= X` 或 `y - r <= 0`）就并入 `n+1`；
- 两圆圆心距平方不超过半径和平方时合并；
- 最后判断两个虚拟节点是否属于同一集合。

所有几何比较都用 64 位整数平方完成，避免浮点误差。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * α(n))
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
