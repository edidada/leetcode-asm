# 1510. Stone Game IV（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-game-iv/)

## 思路

标准博弈 DP：`dp[i]` 表示还剩 `i` 颗石子时先手是否必胜。

```
dp[0] = false
dp[i] = 存在 j >= 1 且 j*j <= i，使 dp[i - j*j] == false
```

从小到大递推，答案即 `dp[n]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n√n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
