# 2295. Replace Elements in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/replace-elements-in-an-array/)

## 思路

每次操作 `[oldValue, newValue]` 需要先把 `oldValue` 替换成 `newValue`，所以必须快速知道某个值当前在数组中的下标。

使用一个开放寻址哈希表维护「值 -> 下标」：

1. 先把初始数组的所有值及其下标插入哈希表；
2. 对每个操作，查出旧值的下标，把该位置改成新值；
3. 再把新值和新下标插入哈希表。

线性探测处理冲突；被替换掉的旧值即使留下过期记录，也不影响后续查询。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

