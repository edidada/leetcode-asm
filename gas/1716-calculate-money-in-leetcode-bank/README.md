# 1716. Calculate Money in Leetcode Bank（GAS 版）

[LeetCode](https://leetcode.com/problems/calculate-money-in-leetcode-bank/)

## 思路

按完整周结算：第 w 周合计 7w+21，剩余天数从下一周起逐日累加。

## GAS 要点

- 周数用除以 7 得到商与余数；剩余部分用等差数列求和公式。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
