# 3619. Count Islands with Total Value Divisible by K（GAS 版）

[LeetCode](https://leetcode.com/problems/count-islands-with-total-value-divisible-by-k/)

## 思路

把网格看成一个四连通图，每个岛屿的“总价值”是其中所有格子数值之和。

遍历每个尚未访问且值大于 0 的格子，用显式栈做 DFS：

1. 弹出格子，累加其权值；
2. 检查上下左右四个方向，把未访问且值大于 0 的格子入栈并标记；
3. DFS 结束后，若岛屿总价值能被 `k` 整除则答案加一。

使用独立的 `visited` 数组，不修改输入网格；总价值用 64 位保存避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
