# 507. Perfect Number

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：`1` 是初始真因子和，枚举 `d = 2..√num`，能整除则同时累加 `d` 与 `num/d`（相同只加一次）；最后比较总和与 `num`。
- 复杂度：时间 O(√num)，空间 O(1)。

## 测试

- 6、28、496、8128 → true；1、2、27 → false。