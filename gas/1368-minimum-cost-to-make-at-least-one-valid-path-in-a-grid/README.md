# 1368. Minimum Cost to Make at Least One Valid Path in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-make-at-least-one-valid-path-in-a-grid/)

## 思路

把「沿着箭头走」看作代价 0 的边，把「在格子里改掉箭头再走」看作代价 1 的边，问题就是 `(0,0)` 到 `(n-1,m-1)` 的最短路。

边权只有 0 和 1，用 0-1 BFS：代价 0 的邻居塞进双端队列头部，代价 1 的塞进尾部，每个点第一次被取出时距离即为最短。

双端队列用大小为 2 的幂的环形数组（65536），`head/tail` 只增不减，取下标时按位与掩码。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·m)
- 空间：O(n·m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。