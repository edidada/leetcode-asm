# 1301. Number of Paths with Max Score（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-paths-with-max-score/)

## 思路

从右下角 `S` 出发向左上角的 `E` 做二维 DP。

- `score[i][j]`：从 `S` 走到 `(i,j)` 的最大得分，初始全为 -1；
- `ways[i][j]`：取到该最大得分的路径条数，模 1e9+7。

`S` 处 `score = 0, ways = 1`。对每个非障碍格，检查三个来源 `(i+1,j)`、`(i,j+1)`、`(i+1,j+1)`：取最大 score，把等于该最大值的来源方案数累加；若格子是数字字符，把数字加到得分上。`X` 不可达。

最终答案在 `(0,0)`（`E`），若不可达返回 `[0, 0]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(mn)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
