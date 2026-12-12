# 1219. Path with Maximum Gold（GAS 版）

[LeetCode](https://leetcode.com/problems/path-with-maximum-gold/)

## 思路

网格最大 25 格，直接 DFS 回溯枚举所有路径：

- 进入格子时把该格的金子临时置 0 当作「已访问」，回溯时还原；
- 四个方向取最大值，加上当前格的金子返回；
- 从每个非空格子出发各跑一次，取全局最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(4^k · n·m)，k 为非空格数（规模小，可接受）
- 空间：O(k) 递归栈

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。