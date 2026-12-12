# 991. Broken Calculator（GAS 版）

[LeetCode](https://leetcode.com/problems/broken-calculator/)

## 思路

从 target 反向推更简单：若 target 是偶数，最后一次操作必然是乘 2（除以 2 回去）；若是奇数，只能是减 1 得到，所以先加 1。当 target 不大于 startValue 时，剩下只能靠连续减 1，次数为 `startValue - target`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log target)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。