  // build from size with default values
  SegmentTree(size_t m_n) : n(m_n), tree(2 * n - 1) { build(0, 0, n); }

  // build from vector
  template <typename T>
  SegmentTree(const vector<T> &arr) : n(arr.size()), tree(2 * n - 1) {
    build(0, 0, n, arr);
  }

  // find value on [ql, qr)
  Node find(int ql, int qr) { return find(0, 0, n, ql, qr); }

  // find value of position qi
  Node find(int qi) { return find(0, 0, n, qi); }

  // update [ql, qr) with newval
  template <typename T> void update(int ql, int qr, const T &newval) {
    update(0, 0, n, ql, qr, newval);
  }

  // update position qi with newval
  template <typename T> void update(int qi, const T &newval) {
    update(0, 0, n, qi, qi + 1, newval);
  }

  // find first index on [ql, qr) that
  // satisfies predicate or -1 if none
  int find_first(int ql, int qr,
                 const function<bool(const Node &)> &predicate) {
    return find_first(0, 0, n, ql, qr, predicate);
  }

  // find first index >= ql that
  // satisfies predicate or -1 if none
  int find_first(int ql, const function<bool(const Node &)> &predicate) {
    return find_first(0, 0, n, ql, n, predicate);
  }

  // find first index that satisfies
  // predicate or -1 if none
  int find_first(const function<bool(const Node &)> &predicate) {
    return find_first(0, 0, n, 0, n, predicate);
  }
