# 2593. Find Score of an Array After Marking All Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/find-score-of-an-array-after-marking-all-elements/)

## 思路

把每个元素的值和下标打包成一个 64 位键 `(value << 17) | index`，按键升序排序。

然后按顺序扫描：若当前下标未被标记，就把它的值加入得分，并标记它自己以及左右相邻的下标。

值较小时键也较小，因此排序后天然按“值优先，下标其次”的顺序处理，符合题意。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（键数组与标记数组）

