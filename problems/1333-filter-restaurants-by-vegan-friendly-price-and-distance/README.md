# 1333. Filter Restaurants by Vegan-Friendly, Price and Distance

[LeetCode](https://leetcode.com/problems/filter-restaurants-by-vegan-friendly-price-and-distance/)

## 思路

1. 按三个条件过滤（`veganFriendly` 为 1 时才要求餐厅标记为 1；价格与距离不超过上限），把通过过滤的餐厅的 rating 记到 `ratById[id]`。
2. 排序规则是「rating 降序，rating 相同则 id 降序」。用桶排序：以 rating 为桶，按 id 从小到大把 id 头插进桶的链表，这样每个桶内部天然是 id 降序。
3. 从最高 rating 往下遍历各桶链表，依次输出 id。

## 复杂度

- 时间：O(n + maxId)
- 空间：O(maxId)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
