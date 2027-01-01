import { useBackend } from 'tgui/backend';
import { Box, Section } from 'tgui-core/components';

import { ChoiceRow, Field, getName, Meter, Pill, Stepper } from './controls';
import type { BodyOrgan, ErpPanelData } from './types';

const ERECT_MODES = [
  { id: 'auto', name: 'Automatic' },
  { id: 'none', name: 'Soft' },
  { id: 'partial', name: 'Partial' },
  { id: 'hard', name: 'Hard' },
];

const OrganCard = (props: { organ: BodyOrgan }) => {
  const { act, data } = useBackend<ErpPanelData>();
  const { organ } = props;
  const { id } = organ;

  return (
    <Box className="ErpPanel__card">
      <div className="ErpPanel__cardTitle">{getName(data.organs, id)}</div>
      {!!organ.has_sensitivity && (
        <Field label="Sensitivity">
          <Stepper
            format={(value) => `×${value.toFixed(1)}`}
            max={data.limits.sensitivity}
            min={0}
            onChange={(value) => act('set_sensitivity', { id, value })}
            step={0.1}
            value={organ.sensitivity}
          />
        </Field>
      )}
      {id === 'penis' && (
        <Field label="Erection">
          <ChoiceRow
            onSelect={(value) => act('set_erect_mode', { value })}
            options={ERECT_MODES}
            selected={data.erect_mode}
          />
        </Field>
      )}
      {!!organ.can_be_filled && (
        <Field label="Overflow">
          <Pill
            selected={!!organ.spill}
            onClick={() => act('toggle_spill', { id })}
          >
            {organ.spill ? 'Spills out' : 'Kept in'}
          </Pill>
        </Field>
      )}
      {organ.soreness > 0 && (
        <Meter label="Soreness" tone="pain" value={organ.soreness} />
      )}
      {organ.fullness > 0 && <Meter label="Fullness" value={organ.fullness} />}
    </Box>
  );
};

export const BodyTab = () => {
  const { data } = useBackend<ErpPanelData>();

  return (
    <Section title="Your body">
      {data.body.map((organ) => (
        <OrganCard key={organ.id} organ={organ} />
      ))}
    </Section>
  );
};
