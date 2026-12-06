# 1954. Minimum Garden Perimeter to Collect Enough Apples

[LeetCode](https://leetcode.com/problems/minimum-garden-perimeter-to-collect-enough-apples/)

## 思路

边长为 `n` 的正方形花园中苹果总数为：

```
2 * n * (n + 1) * (2n + 1)
```

该值随 `n` 单调递增，因此可以二分最小的满足 `apples >= neededApples` 的 `n`，答案即周长 `8 * n`。上界取 `1e6` 足够（对应苹果数约 `4e18`，仍在 64 位范围内）。

## 复杂度

- 时间：O(log 1e6)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
