# 3516. Find Closest Person（GAS 版）

[LeetCode](https://leetcode.com/problems/find-closest-person/)

## 思路

分别计算 `|x - z|` 和 `|y - z|`，比较大小：第一个人更近返回 1，第二个人更近返回 2，距离相同返回 0。绝对值通过符号位技巧实现。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
