# 3457. Eat Pizzas!

[LeetCode](https://leetcode.com/problems/eat-pizzas/)

## 思路

每天吃恰好 4 个披萨。共有 `n / 4` 天：

- 奇数天获得这 4 个中的最大值，因此优先取当前最大的披萨；
- 偶数天获得这 4 个中的第二大值，因此每组取两个最大的，贡献其中较小的那个。

排序后，先取最大的 `odd` 个作为奇数天收益；剩余的偶数天从 `n - odd - 2` 开始，每隔一个取一个。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
