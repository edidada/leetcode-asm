# 3471. Find the Largest Almost Missing Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-largest-almost-missing-integer/)

## 思路

枚举所有长度为 `k` 的子数组。对每个窗口去重后，把窗口内出现的每个值的“出现窗口数”加一。最后从大到小扫描 0 到 50，找到计数恰好为 1 的最大值；没有则返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * k + 50)
- 空间：O(50)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
