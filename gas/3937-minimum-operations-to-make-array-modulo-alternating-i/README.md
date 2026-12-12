# 3937. Minimum Operations to Make Array Modulo Alternating I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-modulo-alternating-i/)

## 思路

对每个候选余数 `t` 与每个元素算环形距离 `min(d, k-d)`，按奇偶下标分别累加成两张代价表；最后枚举互不相同的 `x`、`y` 取最小和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(nk + k^2)
- 空间：O(k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
