# 1184. Distance Between Bus Stops（GAS 版）

[LeetCode](https://leetcode.com/problems/distance-between-bus-stops/)

## 思路

先规范化 start < destination，把区间内的边权之和作为顺时针距离，总和减去它就是另一方向的距离，两者取小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
