# 1620. Coordinate with Maximum Network Quality

[LeetCode](https://leetcode.com/problems/coordinate-with-maximum-network-quality/)

## 思路

坐标范围只有 `0..50`，可以直接枚举全部 51 × 51 个整数坐标，对每个坐标
累加所有信号塔的贡献。信号塔 `(xi, yi, qi)` 对点 `(x, y)` 的贡献为
`floor(qi / (1 + distance))`，其中 `distance` 为欧几里得距离。

为避免浮点运算，设所需整数商为 `m`，则条件 `m * (1 + sqrt(d)) <= q`
等价于 `m^2 * d <= (q - m)^2`，从 `q` 向下枚举即可。

坐标按 `x` 从小到大、`y` 从小到大的顺序遍历，只在质量严格变大时更新，
即可满足坐标字典序最小的要求。

## 复杂度

- 时间：O(51 * 51 * n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
