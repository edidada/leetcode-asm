# 518. Coin Change II

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：完全背包的组合计数。外层枚举硬币、内层金额从小到大，保证每种组合只按固定顺序计一次；`dp[0] = 1`。
- 复杂度：时间 O(coinsSize·amount)，空间 O(amount)。

## 测试

- coins=[1,2,5], amount=5 → 4；[2], 3 → 0；[10], 10 → 1；amount=0 → 1。