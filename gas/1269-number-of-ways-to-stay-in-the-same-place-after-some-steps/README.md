# 1269. Number of Ways to Stay in the Same Place After Some Steps（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-stay-in-the-same-place-after-some-steps/)

## 思路

`dp[i]` 表示当前步数后停在位置 `i` 的方案数。每一步由「留在原地」「左移」「右移」转移而来：

```
ndp[i] = dp[i] + dp[i-1] + dp[i+1]
```

有效下标范围是 `0 .. min(steps, arrLen-1)`，超出部分状态必为 0，可以直接裁剪数组长度以减少计算。滚动数组交替使用两个缓冲区，结果对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(steps * min(steps, arrLen))
- 空间：O(min(steps, arrLen))
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
