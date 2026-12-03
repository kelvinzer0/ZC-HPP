/// Close-field comparison for models that don't extend Equatable.
///
/// Placeholder: compares by identity then top-level equality.
bool runCloseCompare(Object a, Object b) => a == b;