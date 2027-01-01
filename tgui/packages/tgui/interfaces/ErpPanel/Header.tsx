import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import {
  Box,
  Button,
  Dropdown,
  Modal,
  Section,
  Slider,
  Stack,
} from 'tgui-core/components';

import { Meter, Pill } from './controls';
import type { ErpPanelData } from './types';

export const Header = () => {
  const { act, data } = useBackend<ErpPanelData>();
  const { block_reason, links, partner, partners } = data;
  const [editedArousal, setEditedArousal] = useState<number | null>(null);

  const stoppable = links.some((link) => link.own);
  let stopTooltip = 'Nothing is happening.';
  if (stoppable) {
    stopTooltip = 'End every action you started.';
  } else if (links.length) {
    stopTooltip = 'Only the one who started this can stop it.';
  }

  const applyArousal = () => {
    act('set_arousal', { value: editedArousal });
    setEditedArousal(null);
  };

  return (
    <Box className="ErpPanel__header">
      <Stack align="center">
        <Stack.Item grow>
          <Dropdown
            fluid
            displayText={partner.name}
            menuWidth="300px"
            onSelected={(ref) => act('set_partner', { ref })}
            options={partners.map((entry) => ({
              displayText: entry.name,
              value: entry.ref,
            }))}
            selected={partner.ref}
          />
        </Stack.Item>
        <Stack.Item>
          <Button
            className="ErpPanel__stop"
            disabled={!stoppable}
            icon="hand"
            onClick={() => act('stop_all')}
            tooltip={stopTooltip}
            tooltipPosition="bottom-end"
          >
            STOP
          </Button>
        </Stack.Item>
      </Stack>

      <Stack mt={0.5}>
        <Stack.Item grow basis={0}>
          <Meter
            label="Your arousal"
            onClick={() => setEditedArousal(data.arousal)}
            value={data.arousal}
          />
        </Stack.Item>
        {partner.arousal !== null && (
          <Stack.Item grow basis={0}>
            <Meter label={partner.name} value={partner.arousal} />
          </Stack.Item>
        )}
      </Stack>

      <Box className="ErpPanel__choices ErpPanel__choices--centered" mt={0.5}>
        <Pill
          selected={!data.frozen}
          onClick={() => act('toggle_frozen')}
          tooltip="Whether your arousal changes at all."
        >
          Arousal
        </Pill>
        <Pill
          disabled={!!partner.is_self}
          selected={!!partner.yielded_to}
          onClick={() => act('toggle_yield')}
          tooltip="Let this partner act as if they were already holding you."
        >
          Yield
        </Pill>
        <Pill
          selected={!!data.moaning}
          onClick={() => act('toggle_moaning')}
          tooltip="Let your character moan on their own."
        >
          Moan
        </Pill>
        <Pill
          selected={!!data.hidden}
          onClick={() => act('toggle_hidden')}
          tooltip="Only those right next to you notice your actions."
        >
          Subtle
        </Pill>
        <Pill
          disabled={!data.lying}
          onClick={() => act('flip')}
          tooltip={data.lying ? 'Turn over.' : 'You have to be lying down.'}
        >
          Turn over
        </Pill>
      </Box>

      {!!partner.yielding && (
        <Box className="ErpPanel__hint" mt={0.5} textAlign="center">
          {partner.name} yields to you.
        </Box>
      )}

      {!!block_reason && (
        <Box className="ErpPanel__warning" mt={0.5}>
          {block_reason}
        </Box>
      )}

      {editedArousal !== null && (
        <Modal>
          <Section title="Set your arousal">
            <Slider
              maxValue={100}
              minValue={0}
              onChange={(_, value) => setEditedArousal(value)}
              step={1}
              unit="%"
              value={editedArousal}
            />
            <Stack justify="flex-end" mt={1}>
              <Stack.Item>
                <Button onClick={() => setEditedArousal(null)}>Cancel</Button>
              </Stack.Item>
              <Stack.Item>
                <Button onClick={applyArousal}>Apply</Button>
              </Stack.Item>
            </Stack>
          </Section>
        </Modal>
      )}
    </Box>
  );
};
