# 1291. Sequential Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/sequential-digits/)

## 思路

「顺次数」完全由位数 `L` 与起始数字 `d` 决定：数字就是 `d, d+1, ..., d+L-1`。位数最多 9，起始数字最多 `10-L`，总和只有 36 个候选。

枚举所有 `(L, d)` 组合，构造出数字后判断是否落在 `[low, high]` 内，按位数递增、同位数按起始数字递增输出即为升序。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)（候选总数 36）
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
