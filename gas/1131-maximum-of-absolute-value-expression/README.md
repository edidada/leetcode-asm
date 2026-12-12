# 1131. Maximum of Absolute Value Expression（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-of-absolute-value-expression/)

## 思路

`|a[i]-a[j]| + |b[i]-b[j]| + |i-j|` 去掉每个绝对值符号后只有 4 种组合：

`(±a[i] ± b[i] + i) - (±a[j] ± b[j] + j)`

对每种组合，扫一遍同时维护最大值与最小值，两者之差就是这种组合下的候选答案，四种取最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。