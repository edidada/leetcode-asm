# 1187. Make Array Strictly Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/make-array-strictly-increasing/)

## 思路

替换时只需要用「`arr1` 里出现过的值」或「`arr2` 里出现过的值」，把它们排序去重后作为候选值域 `vals`（大小 m）。

`dp[v]`：处理到当前位置、且当前元素取值为 `vals[v]` 时的最少替换次数。

转移时要求严格递增，所以上一位的取值必须小于 `vals[v]`，用前缀最小值 `pre[v] = min(dp[0..v-1])` 一次扫完：

- 若 `vals[v] == arr1[i]`，可以保留原值，代价 0：`dp'[v] = pre[v]`；
- 否则必须替换成 `vals[v]`，代价 1：`dp'[v] = pre[v] + 1`。

答案取最后一层的最小值；若仍是无穷大说明无法做到，返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·(n+m))，n, m ≤ 2000
- 空间：O(n+m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。