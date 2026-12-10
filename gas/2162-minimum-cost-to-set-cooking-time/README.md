# 2162. Minimum Cost to Set Cooking Time（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-set-cooking-time/)

## 思路

`targetSeconds` 只有两种合法表示：

1. `m = targetSeconds / 60`，`s = targetSeconds % 60`；
2. `m = targetSeconds / 60 - 1`，`s = targetSeconds % 60 + 60`（当 `targetSeconds >= 60` 时）。

对每种表示生成按键序列：分钟部分不带前导 0，秒数固定两位，最后去掉整体前导 0（至少保留一位）。模拟从 `startAt` 开始按键，数字变化时支付 `moveCost`，每次按下支付 `pushCost`，取两种表示的较小代价。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

