# 365. Water and Jug Problem

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：`target > x + y` 直接不可行；`target == 0` 可行；否则要求 `target` 是 `gcd(x, y)` 的倍数。`x` 或 `y` 为 0 时单独判断。
- 复杂度：时间 O(log min(x, y))，空间 O(1)。

## 测试

- `3,5,4` 可行；`2,6,5` 不可行；`1,2,3` 可行；`0,0,0` 可行且 `0,0,1` 不可行；`0,5,5` 可行、`0,5,3` 不可行。