# 515. Find Largest Value in Each Tree Row

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：层序遍历，记下每层结点数，逐层求最大值压入结果数组；空树返回空数组。
- 复杂度：时间 O(n)，空间 O(n)（静态队列 + 返回值）。

## 测试

- `[1,3,2,5,3,null,9]` → [1,3,9]；`[1,2,3]` → [1,3]；空树 → []。