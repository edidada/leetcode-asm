# 1708. Largest Subarray Length K

[LeetCode](https://leetcode.com/problems/largest-subarray-length-k/)

## 思路

长度固定为 `k` 时，子数组的字典序由第一个元素决定。因此只需在所有合法起点中找 `nums[start]` 最大的位置，若相同则保留最左边的位置。返回该位置在原数组中的指针，长度写入 `returnSize`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
