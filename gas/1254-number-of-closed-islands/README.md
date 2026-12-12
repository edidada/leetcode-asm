# 1254. Number of Closed Islands（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-closed-islands/)

## 思路

封闭岛等价于「不与边界连通的 0 连通块」。

先用 DFS 把所有与边界连通的 0 改成 1（从四条边出发泛洪），之后再扫一遍矩阵，每个剩下的 0 就是一个封闭岛，泛洪并计数。

以显式数组代替递归栈，避免深度过大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
