enum TodoStateType {
  active('Active'),
  done('Done');

  final String label;
  const TodoStateType(this.label);

  static TodoStateType fromString(String? type) {
    switch (type) {
      case 'ACTIVE':
        return TodoStateType.active;
      case 'DONE':
        return TodoStateType.done;
      default:
        return TodoStateType.active;
    }
  }
}
