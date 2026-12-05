# 3168. Minimum Number of Chairs in a Waiting Room

[LeetCode](https://leetcode.com/problems/minimum-number-of-chairs-in-a-waiting-room/)

## 思路

扫描事件序列：遇到 `E` 当前人数加一，遇到 `L` 减一，过程中出现过的最大人数就是所需的最少椅子数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
