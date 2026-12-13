# 501. Find Mode in Binary Search Tree

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：BST 中序得到升序数组，扫描求出最大连续段长度（众数频次），再扫一遍把所有达到该频次的值写入 `malloc` 出来的结果数组。
- 复杂度：时间 O(n)，空间 O(n)。

## 测试

- `[1,null,2,2]` → [2]；`[0]` → [0]；`[1,null,2,1,2]`（值 1 与 2 各出现两次）→ [1,2]。