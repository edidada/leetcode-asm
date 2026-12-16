# 341. Flatten Nested List Iterator

头文件里定义 `NestedInteger { int isInteger; int value; NestedInteger **list; int size; }`（偏移 0 / 4 / 8 / 16）。

- `nestedIteratorCreate`：递归摊平（`ni_walk`）把嵌套结构中的所有整数写进 `vals` 数组；
- 迭代器 `{ int *vals; int n; int idx; }`；`next` 返回 `vals[idx++]`，`hasNext` 比较 `idx < n`。

复杂度：建表 O(总元素数)，`next` / `hasNext` O(1)。
