# 793. Preimage Size of Factorial Zeroes Function

[LeetCode](https://leetcode.com/problems/preimage-size-of-factorial-zeroes-function/)

## 思路

`f(n)` = n! 末尾零的个数 = n/5 + n/25 + ...，单调不减。二分求最小的满足 `f(n) >= k` 的 n；因为递增是 ×5 阶梯，跳跃幅度最多 5，所以 `f(n) == k` 时恰有 5 个解，否则 0 个。

注意 n 可达 5×10⁹，二分与除法的中间量要用 64 位。

## 复杂度

- 时间 O(log²k)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
