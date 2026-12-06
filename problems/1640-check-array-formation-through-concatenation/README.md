# 1640. Check Array Formation Through Concatenation

[LeetCode](https://leetcode.com/problems/check-array-formation-through-concatenation/)

## 思路

从左到右处理 `arr`。对当前位置 `i`，找到一个首元素等于 `arr[i]` 的 piece，逐元素验证该 piece 与 `arr[i...]` 完全一致；匹配后把 `i` 跳过整个 piece 的长度。若某个位置找不到对应的 piece 则返回 false。

## 复杂度

- 时间：O(n·p)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
