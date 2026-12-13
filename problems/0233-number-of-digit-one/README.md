# 233. Number of Digit One

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：按位统计。设 `factor` 为当前位权重，`higher = n/(factor*10)`、`cur = (n/factor)%10`、`lower = n%factor`，该位贡献为 `higher*factor` 加 `cur>1 ? factor : cur==1 ? lower+1 : 0`。
- 复杂度：时间 O(log n)，空间 O(1)。全程 64 位避免 `factor*10` 溢出。

## 测试

- 13 → 6，0 → 0，9 → 1，100 → 21，1000 → 301，10^9 → 900000001。