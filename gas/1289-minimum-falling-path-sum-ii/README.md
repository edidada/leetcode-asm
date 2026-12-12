# 1289. Minimum Falling Path Sum II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-falling-path-sum-ii/)

## 思路

逐行做 DP。第 `i` 行第 `j` 列的答案来自上一行「除第 `j` 列之外的最小值」，因此只需要维护上一行的最小值 `min1`、次小值 `min2` 以及 `min1` 所在的列号。

转移为：

```
cur[j] = grid[i][j] + (j == colOfMin1 ? min2 : min1)
```

最后一行 dp 的最小值即答案。n ≤ 200，用一维数组按行覆盖。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
