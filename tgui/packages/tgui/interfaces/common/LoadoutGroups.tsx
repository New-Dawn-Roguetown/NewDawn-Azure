import { type CSSProperties, useState } from 'react';
import { Box, Table } from 'tgui-core/components';

import { sanitizeText } from '../../sanitize';
import { FONT_BODY, INK_FAINT, INK_SOFT, SEAL_GREEN } from './parchment';

const DEFAULT_GROUP = 'General';

type GroupedItem = {
  name: string;
  display_name: string;
  category: string;
  sub_category: string;
};

type GroupHeader = {
  key: string;
  label: string;
  count: number;
  selectedCount: number;
  collapsed: boolean;
};

export type LoadoutRow<T> =
  | { group: GroupHeader; item?: undefined }
  | { group?: undefined; item: T };

const groupKeyOf = (item: GroupedItem) =>
  `${item.category}|${item.sub_category}`;

export const compareGroups = (a: string, b: string) => {
  if (a === b) {
    return 0;
  }
  if (a === DEFAULT_GROUP) {
    return 1;
  }
  if (b === DEFAULT_GROUP) {
    return -1;
  }
  return a.localeCompare(b);
};

export const useCollapsedGroups = () => {
  const [collapsed, setCollapsed] = useState<Set<string>>(() => new Set());

  const toggle = (key: string) => {
    const next = new Set(collapsed);
    if (!next.delete(key)) {
      next.add(key);
    }
    setCollapsed(next);
  };

  const toggleAll = (keys: string[]) => {
    const next = new Set(collapsed);
    const expand = keys.every((key) => collapsed.has(key));
    for (const key of keys) {
      if (expand) {
        next.delete(key);
      } else {
        next.add(key);
      }
    }
    setCollapsed(next);
  };

  return { collapsed, toggle, toggleAll };
};

export const buildLoadoutRows = <T extends GroupedItem>(options: {
  items: T[];
  selectedNames: Set<string>;
  collapsed: Set<string>;
  showCategory: boolean;
}): { rows: LoadoutRow<T>[]; groupKeys: string[] } => {
  const { items, selectedNames, collapsed, showCategory } = options;

  const groups = new Map<string, T[]>();
  for (const item of items) {
    const key = groupKeyOf(item);
    const groupItems = groups.get(key);
    if (groupItems) {
      groupItems.push(item);
    } else {
      groups.set(key, [item]);
    }
  }

  if (groups.size < 2) {
    return { rows: items.map((item) => ({ item })), groupKeys: [] };
  }

  const rows: LoadoutRow<T>[] = [];
  for (const [key, groupItems] of groups) {
    const { category, sub_category } = groupItems[0];
    const isCollapsed = collapsed.has(key);
    rows.push({
      group: {
        key,
        label: showCategory ? `${category} - ${sub_category}` : sub_category,
        count: groupItems.length,
        selectedCount: groupItems.filter((item) => selectedNames.has(item.name))
          .length,
        collapsed: isCollapsed,
      },
    });
    if (!isCollapsed) {
      rows.push(...groupItems.map((item) => ({ item })));
    }
  }
  return { rows, groupKeys: [...groups.keys()] };
};

const groupCellStyle: CSSProperties = {
  color: INK_SOFT,
  fontSize: FONT_BODY,
  fontWeight: 'bold',
  borderBottom: `1px solid ${INK_FAINT}`,
  padding: '8px 6px 2px 6px',
  cursor: 'pointer',
  userSelect: 'none',
};

export const LoadoutGroupRow = (props: {
  group: GroupHeader;
  onToggle: () => void;
}) => {
  const { group, onToggle } = props;

  return (
    <Table.Row onClick={onToggle}>
      <Table.Cell colSpan={2} style={groupCellStyle}>
        <Box inline width={1.2}>
          {group.collapsed ? '\u25B6' : '\u25BC'}
        </Box>
        {group.label} ({group.count})
        {group.selectedCount > 0 && (
          <Box inline color={SEAL_GREEN} ml={0.5}>
            {'\u2713'} {group.selectedCount}
          </Box>
        )}
      </Table.Cell>
    </Table.Row>
  );
};

const formattedDescriptions = new Map<string, string>();

const formatDescription = (desc: string) => {
  let html = formattedDescriptions.get(desc);
  if (html === undefined) {
    html = sanitizeText(desc);
    formattedDescriptions.set(desc, html);
  }
  return html;
};

export const LoadoutDescription = (props: { desc: string | null }) => (
  <Box
    // biome-ignore lint/security/noDangerouslySetInnerHtml: sanitized above
    dangerouslySetInnerHTML={{ __html: formatDescription(props.desc || '') }}
  />
);
