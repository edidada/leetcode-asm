# 1292. Maximum Side Length of a Square with Sum Less than or Equal to Threshold（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-side-length-of-a-square-with-sum-less-than-or-equal-to-threshold/)

## 思路

先做二维前缀和，任意子方阵的和可用四角公式 O(1) 求出。

因为元素非负，边长 `s` 可行则所有更小的边长必然也可行，具有单调性，于是对 `s` 在 `[1, min(m, n)]` 上二分；判定时枚举所有 `s×s` 子方阵，看是否存在和 ≤ `threshold` 的。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn + mn log min(m,n))
- 空间：O(mn)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
