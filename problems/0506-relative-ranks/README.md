# 506. Relative Ranks

[LeetCode](https://leetcode.com/problems/relative-ranks/)

## 思路

名次定义为 1 加上比它大的元素个数（O(n^2) 暴力），前三名映射到奖牌字符串，其余数字格式化输出。

## 复杂度

- 时间 O(n^2)，空间 O(n) 输出

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
