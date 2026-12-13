# 319. Bulb Switcher

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：第 i 个灯泡最终亮着当且仅当 i 是完全平方数，答案是 `floor(sqrt(n))`，用递增平方判断。
- 复杂度：时间 O(sqrt(n))，空间 O(1)。

## 测试

- 0/1/3/4/15 → 0/1/1/2/3，99999999 → 9999。