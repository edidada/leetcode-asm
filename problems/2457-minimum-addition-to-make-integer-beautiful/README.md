# 2457. Minimum Addition to Make Integer Beautiful

[LeetCode](https://leetcode.com/problems/minimum-addition-to-make-integer-beautiful/)

## 思路

依次尝试把 `n` 向上取整到 `10`、`100`、`1000`……的倍数。对每个候选值计算数位和，第一个满足数位和不超过 `target` 的候选值减去 `n` 就是最小增量。因为最终取整到比 `n` 高一位的 `10` 的幂时数位和必然为 1，所以循环一定会结束。

## 复杂度

- 时间：O(log^2 n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
