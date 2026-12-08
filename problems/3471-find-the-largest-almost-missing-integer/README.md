# 3471. Find the Largest Almost Missing Integer

[LeetCode](https://leetcode.com/problems/find-the-largest-almost-missing-integer/)

## 思路

枚举所有长度为 `k` 的子数组。对每个窗口去重后，把窗口内出现的每个值的“出现窗口数”加一。最后从大到小扫描 0 到 50，找到计数恰好为 1 的最大值；没有则返回 `-1`。

## 复杂度

- 时间：O(n * k + 50)
- 空间：O(50)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
