# 3207. Maximum Points After Enemy Battles（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-points-after-enemy-battles/)

## 思路

每次都击败能量最低的敌人最划算；其余敌人可以在拥有至少 1 分后从强到弱转化为能量。设最小敌人能量为 `mn`、总能量为 `sum`，则：

- 若 `currentEnergy < mn`，答案为 0；
- 否则答案为 `(currentEnergy + sum - mn) / mn`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

