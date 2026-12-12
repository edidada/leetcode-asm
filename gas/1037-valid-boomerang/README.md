# 1037. Valid Boomerang（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-boomerang/)

## 思路

用叉积判断三点是否共线：`(x1-x0)*(y2-y0) - (y1-y0)*(x2-x0) != 0` 即为回旋镖；三点重合时叉积为 0 自然返回 false。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
