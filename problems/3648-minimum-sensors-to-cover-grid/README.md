# 3648. Minimum Sensors to Cover Grid

[LeetCode](https://leetcode.com/problems/minimum-sensors-to-cover-grid/)

## 思路

一个传感器覆盖与其切比雪夫距离不超过 `k` 的所有格子，也就是一个 `(2k+1) × (2k+1)` 的正方形。

行方向和列方向可以独立考虑：每一行最多覆盖连续 `2k+1` 行，每一列最多覆盖连续 `2k+1` 列，因此最少传感器数为

```
ceil(n / (2k+1)) * ceil(m / (2k+1))
```

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
