function ListComponent({ items, renderItem }) {
  return (
    <ul>
      {items.map(item => renderItem(item))}
    </ul>
  );
}

export default ListComponent;
