# 3790. Smallest All-Ones Multiple（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-all-ones-multiple/)

## 思路

从 1 开始递推余数 `rem = (rem * 10 + 1) % k`，首次 `rem == 0` 时的位数即答案。余数状态只有 k 个，k 步内不出现 0 就返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
