# 973. K Closest Points to Origin（GAS 版）

[LeetCode](https://leetcode.com/problems/k-closest-points-to-origin/)

## 思路

用平方距离避免开根：做 k 轮线性选择，每轮取未被选中的最近点（O(nk)），结果按 `[x, y]` 返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * k)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
