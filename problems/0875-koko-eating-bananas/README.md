# 875. Koko Eating Bananas

[LeetCode](https://leetcode.com/problems/koko-eating-bananas/)

## 思路

答案具有单调性：速度 k 越大耗时越短。在 `[1, max(piles)]` 上二分 k，判定函数为 `sum(ceil(p/k)) <= h`。

## 复杂度

- 时间：O(n log max)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
