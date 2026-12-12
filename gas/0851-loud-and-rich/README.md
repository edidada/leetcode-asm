# 851. Loud and Rich（GAS 版）

[LeetCode](https://leetcode.com/problems/loud-and-rich/)

## 思路

`ans[i]` 先初始化为 `i`。对每条“a 比 b 有钱”的边反复松弛：若 `quiet[ans[a]] < quiet[ans[b]]`，则 `ans[b] = ans[a]`。松弛 n 轮即可覆盖传递闭包。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·E)
- 空间：O(n)
