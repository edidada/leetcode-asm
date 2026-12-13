# 188. Best Time to Buy and Sell Stock IV

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：`k >= n/2` 退化为不限次数，累加所有正差价；否则对 `1..k` 维护 `buy/sell` 两个状态做转移。
- 复杂度：时间 O(n·k)，空间 O(k)。

## 测试

- `k=2, [2,4,1]` 期望 2；`k=2, [3,2,6,5,0,3]` 期望 7；`k=0` 期望 0；`k` 很大时期望 4。