# 2594. Minimum Time to Repair Cars

[LeetCode](https://leetcode.com/problems/minimum-time-to-repair-cars/)

## 思路

二分答案“最少时间 T”。对时间 `T`，一个等级为 `rank` 的机械师能修

```
floor(sqrt(T / rank))
```

辆车（因为修 k 辆需要 `rank * k^2` 时间）。把所有人的修车数相加，若不少于 `cars`，说明 `T` 可行。

二分的上界取 `minRank * cars^2`（最慢的机械师单独修完所有车的时间）。平方根用整数二分，避免浮点运算。

## 复杂度

- 时间：O(n log(minRank · cars²))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
