# 3592. Inverse Coin Change（GAS 版）

[LeetCode](https://leetcode.com/problems/inverse-coin-change/)

## 思路

按金额从小到大推导面额。用已经确定的面额做完全背包得到 `dp[i]`：

- `dp[i] == numWays[i]`：`i` 不是新面额；
- `dp[i] < numWays[i]`：`i` 必须是一个新面额，加入后继续更新 `dp`；
- `dp[i] > numWays[i]`：无解，返回空数组。

为避免无解输入时数值爆炸，`dp` 使用 64 位并做上限截断。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
