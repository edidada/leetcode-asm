# 208. Implement Trie (Prefix Tree)

每个节点是一个 26 叉的指针数组 + 一个「是单词结尾」的标记：

- 节点布局：`next[26]` 指针占偏移 `0..200`，`isEnd` 在偏移 `208`，`calloc(1, 216)` 清零；
- `insert`：逐字符找子节点，缺失就 `calloc` 一个，走完后把 `isEnd` 置 1（字符 `'a'..'z'` 直接减 97 当下标）；
- `search`：走到末尾后返回 `isEnd`；
- `startsWith`：逐个字符走得通就返回真（不看 `isEnd`）。

`insert / search / startsWith` 均为 `O(len)`，空间 `O(总字符数 × 26)`。