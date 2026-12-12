# 1263. Minimum Push Box（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-push-box/)

## 思路

状态取 `(箱子位置, 人位置)`。人的普通移动不消耗推箱子次数（代价 0），把箱子推进相邻空格代价 1，于是这是 0-1 权图上的最短路。

用 0-1 BFS：维护「当前层队列」和「下一层队列」。从当前层队首取状态，代价 0 的邻居重新塞回当前层队尾（保证同层全部处理完），代价 1 的邻居塞进下一层。层数即已用的推箱子次数。

一旦某次推箱子把箱子推到 `T`，当前层数 + 1 就是答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((nm)^2)
- 空间：O((nm)^2)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
