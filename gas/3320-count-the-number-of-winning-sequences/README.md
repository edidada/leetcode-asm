# 3320. Count The Number of Winning Sequences（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-winning-sequences/)

## 思路

维护 `gap = Alice 得分 - Bob 得分`。每轮 Bob 的得分变化只取决于
Alice 的出招和 Bob 的出招（且 Bob 不能连续两轮出同样的招）。

`dp[last][gap]` 表示当前轮结束后、Bob 上一轮出招为 `last`、分差为 `gap`
的方案数。逐轮滚动，最后把所有 `gap < 0` 的状态累加即可。

分差范围是 `[-n, n]`，用固定偏移量映射到数组下标。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
