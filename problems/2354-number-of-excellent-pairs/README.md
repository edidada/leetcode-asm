# 2354. Number of Excellent Pairs

[LeetCode](https://leetcode.com/problems/number-of-excellent-pairs/)

## 思路

利用恒等式：

```
popcount(a & b) + popcount(a | b) = popcount(a) + popcount(b)
```

于是“优质”只取决于两个数的置位数之和是否不小于 `k`。数对与顺序有关，且相同的值只算一次，因此先排序去重，再用 `freq[popcount]` 统计每种置位数的出现次数。

最后枚举置位数 `i`、`j`，若 `i + j >= k`，就把 `freq[i] * freq[j]` 累加到答案中（有序对，包含 `(v, v)`）。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
