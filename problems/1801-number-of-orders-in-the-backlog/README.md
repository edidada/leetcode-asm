# 1801. Number of Orders in the Backlog

[LeetCode](https://leetcode.com/problems/number-of-orders-in-the-backlog/)

## 思路

模拟撮合过程，用两个按价格有序的数组维护积压：

- 买单积压按价格降序排列，价格最高的先被卖单撮合；
- 卖单积压按价格升序排列，价格最低的先被买单撮合。

新买单会依次吃掉价格不高于它的卖单，新卖单会依次吃掉价格不低于它的买单。
未能完全成交的剩余数量按价格插入对应积压。最后把两个积压的数量相加并对 `1e9 + 7` 取模。

## 复杂度

- 时间：O(n^2)（有序数组插入/删除）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
