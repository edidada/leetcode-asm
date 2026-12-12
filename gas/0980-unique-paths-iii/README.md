# 980. Unique Paths III（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-paths-iii/)

## 思路

网格里有 1（起点）、2（终点）、-1（障碍）和若干空格，要求从起点走到终点且恰好经过每个空格一次。用回溯 DFS：进入空格前把它临时改成 3 标记已访问，递归返回后还原；走到终点时只有「剩余待访问格数 = 0」才计一条路径。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(4^空格数)，空格 ≤ 20
- 空间：O(格子数)（递归栈）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
