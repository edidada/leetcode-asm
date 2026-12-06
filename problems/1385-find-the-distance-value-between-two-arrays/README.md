# 1385. Find the Distance Value Between Two Arrays

[LeetCode](https://leetcode.com/problems/find-the-distance-value-between-two-arrays/)

## 思路

枚举 `arr1` 的每个元素 `a`，再枚举 `arr2` 的每个元素 `b`，若存在 `|a-b| <= d` 则 `a` 不满足条件；否则答案加一。

## 复杂度

- 时间：O(n·m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
