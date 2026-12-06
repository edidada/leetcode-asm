# 2001. Number of Pairs of Interchangeable Rectangles

[LeetCode](https://leetcode.com/problems/number-of-pairs-of-interchangeable-rectangles/)

## 思路

两个矩形可互换当且仅当宽高比相同。用最大公约数把每个矩形约分成最简比例 `(w/g, h/g)`，排序后相同比例会聚在一起。若某组大小为 k，则贡献 `k * (k - 1) / 2` 对。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
