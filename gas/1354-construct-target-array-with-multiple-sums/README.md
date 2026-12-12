# 1354. Construct Target Array With Multiple Sums（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-target-array-with-multiple-sums/)

## 思路

正向构造不好做，反向还原是唯一的：最后一步一定是把某个元素 `x` 换成了 `sum`（全部元素之和），所以有

\[ x = \text{sum} - (\text{sum} - x) \]

反向操作就是把当前**最大值** `m` 变成 `m - rest`，其中 `rest = sum - m`。

判断与加速：

1. `rest == 0` 或 `m <= rest` → 无法还原（还原后的值会是非正数），返回 `false`。
2. 若最大值已经是 1，说明全部元素都是 1，返回 `true`。
3. 一次反向可能重复很多次，用除法一次跳过多轮：`k = (m-1)/rest`，令 `m -= k*rest`、`sum -= k*rest`。

堆维护最大值，整体是 O(n log n) 级别。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n · log S)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
