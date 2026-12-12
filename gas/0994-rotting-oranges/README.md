# 994. Rotting Oranges（GAS 版）

[LeetCode](https://leetcode.com/problems/rotting-oranges/)

## 思路

多源 BFS。先扫描一遍：统计新鲜橘子数量，把所有腐烂橘子入队。然后按层出队，每层把相邻的新鲜橘子变腐烂并压入队列，层数即分钟数。某层结束后若新鲜橘子已清零就返回分钟数；队列空了还有新鲜橘子则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。