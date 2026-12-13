# 878. Nth Magical Number

`count(x) = x/a + x/b - x/lcm(a,b)` 单调不减，二分最小的 `x` 使 `count(x) >= n`，这个 `x` 就是第 n 个神奇数字。范围用 64 位，结果取模 1e9+7。

- 时间 O(log(min(a,b)*n))，空间 O(1)。