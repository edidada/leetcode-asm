# 2113. Elements in Array After Removing and Replacing Elements

[LeetCode](https://leetcode.com/problems/elements-in-array-after-removing-and-replacing-elements/)

## 思路

整个删除/恢复过程以 `2n` 为周期。先把时间对 `2n` 取模得到 `t`：

- `t <= n`：删除阶段，当前长度 `n - t`，下标 `i` 对应原数组的 `i + t`；
- `t > n`：恢复阶段，当前长度 `t - n`，下标 `i` 对应原数组的 `i`。

长度不足时答案为 `-1`。

## 复杂度

- 时间：O(q)
- 空间：O(q)（返回数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
