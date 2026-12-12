# 3424. Minimum Cost to Make Arrays Identical（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-make-arrays-identical/)

## 思路

两个数组长度必须相同，否则直接返回 -1。之后有两种方案：

1. 不重排 `brr`，逐位修改，代价 `Σ |arr[i] - brr[i]|`；
2. 花 `k` 的代价把 `brr` 任意重排，最优是对两个数组都排序后一一对应，
   代价 `k + Σ |sorted(arr)[i] - sorted(brr)[i]|`。

取两者较小值。排序用堆排序，差值用 64 位整数累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
