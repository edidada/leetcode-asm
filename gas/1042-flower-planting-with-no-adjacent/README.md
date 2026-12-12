# 1042. Flower Planting With No Adjacent（GAS 版）

[LeetCode](https://leetcode.com/problems/flower-planting-with-no-adjacent/)

## 思路

题目保证每个花园最多 3 条通路，而可选颜色有 4 种，所以按编号从小到大依次给每个花园挑一个「邻居里还没用过」的颜色，一定选得到。

邻接表用「头插链表」的静态数组实现：`head[v]` 存第一条边的下标，`nxt[e]` 存下一条边，`to[e]` 存对面端点，避免动态分配。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。