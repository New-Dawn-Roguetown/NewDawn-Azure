import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Box, Input, Section } from 'tgui-core/components';

import { ChoiceRow } from './controls';
import type { ErpPanelData, Kink } from './types';

const KINK_VALUES = [
  { id: '-1', name: 'Dislike' },
  { id: '0', name: 'Neutral' },
  { id: '1', name: 'Like' },
];

const getPartnerText = (kink: Kink) => {
  const value = String(kink.partner_value ?? 0);
  return KINK_VALUES.find((entry) => entry.id === value)?.name;
};

export const KinksTab = () => {
  const { act, data } = useBackend<ErpPanelData>();
  const [search, setSearch] = useState('');
  const query = search.trim().toLowerCase();

  const shown = data.kinks.filter((kink) =>
    `${kink.name} ${kink.description}`.toLowerCase().includes(query),
  );

  return (
    <Section title="Preferences">
      <Input
        fluid
        mb={1}
        onChange={setSearch}
        placeholder="Search preferences..."
        value={search}
      />
      {shown.map((kink) => (
        <Box key={kink.id} className="ErpPanel__card">
          <div className="ErpPanel__cardTitle">{kink.name}</div>
          <div className="ErpPanel__hint">{kink.description}</div>
          <ChoiceRow
            onSelect={(value) =>
              act('set_kink', { id: kink.id, value: Number(value) })
            }
            options={KINK_VALUES}
            selected={String(kink.value)}
          />
          {!data.partner.is_self && (
            <div className="ErpPanel__hint">
              {data.partner.name}: {getPartnerText(kink)}
            </div>
          )}
        </Box>
      ))}
      {!shown.length && (
        <Box className="ErpPanel__empty">No preferences match.</Box>
      )}
    </Section>
  );
};
