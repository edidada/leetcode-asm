# 2162. Minimum Cost to Set Cooking Time

[LeetCode](https://leetcode.com/problems/minimum-cost-to-set-cooking-time/)

## 思路

`targetSeconds` 只有两种合法表示：

1. `m = targetSeconds / 60`，`s = targetSeconds % 60`；
2. `m = targetSeconds / 60 - 1`，`s = targetSeconds % 60 + 60`（当 `targetSeconds >= 60` 时）。

对每种表示生成按键序列：分钟部分不带前导 0，秒数固定两位，最后去掉整体前导 0（至少保留一位）。模拟从 `startAt` 开始按键，数字变化时支付 `moveCost`，每次按下支付 `pushCost`，取两种表示的较小代价。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
