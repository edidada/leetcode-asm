# 1801. Number of Orders in the Backlog（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-orders-in-the-backlog/)

## 思路

模拟撮合：买单积压按价格降序、卖单积压按价格升序保存，新单先吃掉可成交的对手单再插入积压。

## GAS 要点

- 两个积压各用价格与数量两个数组按插入排序维护；部分成交只减数量；最后总量对 1e9+7 取模。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 + n*V)
- 空间：O(n)
