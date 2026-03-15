extension IndexedMap<T> on Iterable<T> {
  Iterable<R> mapIndexed<R>(R Function(T element, int index) convert) sync* {
    var index = 0;
    for (var element in this) {
      yield convert(element, index++);
    }
  }
}

extension SwappableList<T> on List<T> {
  void swap(int first, int second) {
    final temp = this[first];
    this[first] = this[second];
    this[second] = temp;
  }

  void reorder(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      // removing the item at oldIndex will shorten the list by 1.
      newIndex -= 1;
    }
    final T element = removeAt(oldIndex);
    insert(newIndex, element);
  }
}

extension MinByMaxBy<T, C extends Comparable> on Iterable<T> {
  T minBy(C Function(T) selector) {
    if (isEmpty) throw StateError("No elements");

    var best = first;
    var bestValue = selector(first);

    for (var el in skip(1)) {
      final v = selector(el);
      if (v.compareTo(bestValue) > 0) {
        best = el;
        bestValue = v;
      }
    }

    return best;
  }

  T maxBy(C Function(T) selector) {
    if (isEmpty) throw StateError("No elements");

    var best = first;
    var bestValue = selector(first);

    for (var el in skip(1)) {
      final v = selector(el);
      if (v.compareTo(bestValue) < 0) {
        best = el;
        bestValue = v;
      }
    }

    return best;
  }
}
