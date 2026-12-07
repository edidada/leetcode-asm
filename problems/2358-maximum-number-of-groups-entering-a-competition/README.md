# 2358. Maximum Number of Groups Entering a Competition

[LeetCode](https://leetcode.com/problems/maximum-number-of-groups-entering-a-competition/)

## 思路

把学生按成绩排序后，按人数 `1, 2, 3, ...` 依次分组：人数严格递增，后一组每人成绩都不低于前一组，因此总分也严格递增。

问题于是变成：最大的 `k` 使 `1 + 2 + ... + k <= n`，即三角数不超过 `n`。循环累加即可，数组内容无需使用。

## 复杂度

- 时间：O(√n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
