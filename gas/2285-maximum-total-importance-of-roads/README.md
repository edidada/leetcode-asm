# 2285. Maximum Total Importance of Roads（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-total-importance-of-roads/)

## 思路

总重要性等于每条边两个端点重要性之和，也就是：

```text
sum(degree[i] * importance[i])
```

由排序不等式，度数越大的节点应分配越大的重要性。因此先统计每个节点的度数，再按度数从小到大依次分配 `1..n`，累加 `degree * importance` 即可。

代码用计数数组表示每个度数出现的次数，避免显式排序。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

