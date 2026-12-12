# 3652. Best Time to Buy and Sell Stock using Strategy

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-using-strategy/)

## 思路

先算出不做修改时的总利润 `base = sum(strategy[i] * prices[i])`，再枚举所有长度为 `k` 的窗口，计算「把窗口前半改为持有、后半改为卖出」带来的增量：

```
delta = sum(prices[s + k/2 .. s + k - 1]) - sum(strategy[i] * prices[i] for i in [s, s + k - 1])
```

答案取 `base + max(0, max(delta))`。前缀和让每个窗口的增量为 O(1)。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
