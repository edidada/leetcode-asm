# 2498. Frog Jump II

[LeetCode](https://leetcode.com/problems/frog-jump-ii/)

## 思路

去程和回程可以共用同一组落点。最优做法是隔一个石头跳一次：去程踩
`0, 2, 4, ...`，回程踩 `..., 5, 3, 1`。这样每段长度要么是
`stones[i] - stones[i-2]`，要么是第一段 `stones[1] - stones[0]`。

答案就是这些长度中的最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
