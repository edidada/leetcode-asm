# 2594. Minimum Time to Repair Cars（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-to-repair-cars/)

## 思路

二分答案“最少时间 T”。对时间 `T`，一个等级为 `rank` 的机械师能修

```
floor(sqrt(T / rank))
```

辆车（因为修 k 辆需要 `rank * k^2` 时间）。把所有人的修车数相加，若不少于 `cars`，说明 `T` 可行。

二分的上界取 `minRank * cars^2`（最慢的机械师单独修完所有车的时间）。平方根用整数二分，避免浮点运算。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log(minRank · cars²))
- 空间：O(1)

