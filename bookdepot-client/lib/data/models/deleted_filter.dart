List getActiveItems(List items) {
  return items.where((b) => b['deleted'] == 0).toList();
}