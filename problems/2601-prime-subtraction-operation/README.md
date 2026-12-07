# 2601. Prime Subtraction Operation

[LeetCode](https://leetcode.com/problems/prime-subtraction-operation/)

## 思路

从数组末尾向前贪心处理。对于位置 `i`，下一个位置的结果已经确定，记为 `next`。
如果 `nums[i] < next`，则不需要操作；否则需要减去一个素数 `p`，使得
`nums[i] - p < next`。为了给更前面的数字留出尽可能大的空间，应选择满足条件的
最小素数。预先用埃氏筛得到 1000 以内的素数表。

## 复杂度

- 时间：O(n + 1000 log log 1000)
- 空间：O(1000)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
