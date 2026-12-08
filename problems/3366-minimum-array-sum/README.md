# 3366. Minimum Array Sum

[LeetCode](https://leetcode.com/problems/minimum-array-sum/)

## 思路

用 3 维 DP 的滚动数组：`dp[j][l]` 表示处理到当前元素、已经使用 `j` 次操作 1 与 `l` 次操作 2 时的最小数组和。

对每个元素 `x` 有五种选择：

1. 不使用操作；
2. 使用操作 1：`ceil(x/2)`；
3. 使用操作 2（需 `x >= k`）：`x-k`；
4. 先操作 1 再操作 2；
5. 先操作 2 再操作 1。

取最小值转移，最后对所有 `j <= op1, l <= op2` 取最小。

## 复杂度

- 时间：O(n·op1·op2)
- 空间：O(op1·op2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
