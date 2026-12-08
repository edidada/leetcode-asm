# 3259. Maximum Energy Boost From Two Drinks

[LeetCode](https://leetcode.com/problems/maximum-energy-boost-from-two-drinks/)

## 思路

设 `A[i]` 表示处理完前 `i+1` 个小时、当前选择饮料 A 时的最大能量；
`B[i]` 同理。切换饮料需要空出一小时，因此：

- `A[i] = max(A[i-1] + energyDrinkA[i], B[i-1])`
- `B[i] = max(B[i-1] + energyDrinkB[i], A[i-1])`

第二个分支表示这一小时用于“净化”，不获得能量。初始
`A[0] = energyDrinkA[0]`、`B[0] = energyDrinkB[0]`，最终答案为
`max(A[n-1], B[n-1])`。

所有 DP 值用 64 位整数保存。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
