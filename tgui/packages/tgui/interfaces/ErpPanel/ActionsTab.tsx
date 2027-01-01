import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Box, Button, Input, Section, Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { ChoiceRow, Field, getName, NamedStepper, Pill } from './controls';
import type { ErpAction, ErpLink, ErpPanelData, OrganSlots } from './types';

const CATEGORY_ALL = 'all';
const CATEGORY_FAVOURITES = 'favourites';
const CATEGORY_EXTREME = 'extreme';

type OrganColumnProps = {
  onSelect: (id: string | null) => void;
  organs: OrganSlots[];
  selected: string | null;
  title: string;
};

const OrganColumn = (props: OrganColumnProps) => {
  const { data } = useBackend<ErpPanelData>();
  const { onSelect, organs, selected, title } = props;

  return (
    <Section fill title={title}>
      {organs.map((organ) => (
        <Button
          key={organ.id}
          fluid
          className="ErpPanel__organ"
          onClick={() => onSelect(selected === organ.id ? null : organ.id)}
          selected={selected === organ.id}
          tooltip={`${organ.free} of ${organ.total} free`}
        >
          {getName(data.organs, organ.id)}
          <span
            className={classes([
              'ErpPanel__slots',
              organ.free <= 0 && 'ErpPanel__slots--busy',
            ])}
          >
            {organ.free}/{organ.total}
          </span>
        </Button>
      ))}
    </Section>
  );
};

type ActionRowProps = {
  action: ErpAction;
  reason: string;
};

const ActionRow = (props: ActionRowProps) => {
  const { act, data } = useBackend<ErpPanelData>();
  const { action, reason } = props;
  const favourite = data.favourites.includes(action.id);

  return (
    <div
      className={classes([
        'ErpPanel__action',
        action.category === CATEGORY_EXTREME && 'ErpPanel__action--extreme',
        reason && 'ErpPanel__action--blocked',
      ])}
    >
      <Button
        className="ErpPanel__actionButton"
        color="transparent"
        disabled={!!reason}
        onClick={() => act('start_action', { id: action.id })}
        tooltip={action.description || undefined}
      >
        <div className="ErpPanel__actionName">{action.name}</div>
        {!!reason && <div className="ErpPanel__reason">{reason}</div>}
      </Button>
      <Button
        className={classes([
          'ErpPanel__star',
          favourite && 'ErpPanel__star--active',
        ])}
        color="transparent"
        icon="star"
        onClick={() => act('toggle_favourite', { id: action.id })}
        tooltip={favourite ? 'Remove from favourites' : 'Add to favourites'}
      />
    </div>
  );
};

const ActionList = () => {
  const { data } = useBackend<ErpPanelData>();
  const { action_states, actions, categories, favourites } = data;
  const [actorOrgan, setActorOrgan] = useState<string | null>(null);
  const [partnerOrgan, setPartnerOrgan] = useState<string | null>(null);
  const [category, setCategory] = useState(CATEGORY_ALL);
  const [onlyAvailable, setOnlyAvailable] = useState(false);
  const [search, setSearch] = useState('');

  const query = search.trim().toLowerCase();

  const matchesCategory = (action: ErpAction) => {
    if (category === CATEGORY_ALL) {
      return action.category !== CATEGORY_EXTREME;
    }
    if (category === CATEGORY_FAVOURITES) {
      return favourites.includes(action.id);
    }
    return action.category === category;
  };

  const shown = actions
    .filter((action) => {
      const reason = action_states[action.id];
      if (reason === undefined || (onlyAvailable && reason)) {
        return false;
      }
      if (actorOrgan && action.actor_organ !== actorOrgan) {
        return false;
      }
      if (partnerOrgan && action.target_organ !== partnerOrgan) {
        return false;
      }
      if (query && !action.name.toLowerCase().includes(query)) {
        return false;
      }
      return matchesCategory(action);
    })
    .sort((first, second) => {
      const firstBlocked = action_states[first.id] ? 1 : 0;
      const secondBlocked = action_states[second.id] ? 1 : 0;
      return (
        firstBlocked - secondBlocked || first.name.localeCompare(second.name)
      );
    });

  return (
    <>
      <Box className="ErpPanel__choices ErpPanel__choices--centered">
        <Pill
          selected={category === CATEGORY_ALL}
          onClick={() => setCategory(CATEGORY_ALL)}
          tooltip="Everything except extreme actions."
        >
          All
        </Pill>
        <Pill
          selected={category === CATEGORY_FAVOURITES}
          onClick={() => setCategory(CATEGORY_FAVOURITES)}
        >
          Favourites
        </Pill>
        {categories.map((entry) => (
          <Pill
            key={entry.id}
            selected={category === entry.id}
            onClick={() => setCategory(entry.id)}
            variant={entry.id === CATEGORY_EXTREME ? 'extreme' : undefined}
          >
            {entry.name}
          </Pill>
        ))}
      </Box>

      <Stack className="ErpPanel__browser" mt={0.5}>
        <Stack.Item className="ErpPanel__column">
          <OrganColumn
            onSelect={setActorOrgan}
            organs={data.actor_organs}
            selected={actorOrgan}
            title="You"
          />
        </Stack.Item>
        <Stack.Item grow basis={0}>
          <Section fill scrollable title={`Actions (${shown.length})`}>
            {shown.map((action) => (
              <ActionRow
                key={action.id}
                action={action}
                reason={action_states[action.id]}
              />
            ))}
            {!shown.length && (
              <Box className="ErpPanel__empty">No actions match.</Box>
            )}
          </Section>
        </Stack.Item>
        <Stack.Item className="ErpPanel__column">
          <OrganColumn
            onSelect={setPartnerOrgan}
            organs={data.partner_organs}
            selected={partnerOrgan}
            title={data.partner.is_self ? 'Yourself' : 'Partner'}
          />
        </Stack.Item>
      </Stack>

      <Stack align="center" mt={0.5}>
        <Stack.Item grow>
          <Input
            fluid
            onChange={setSearch}
            placeholder="Search actions..."
            value={search}
          />
        </Stack.Item>
        <Stack.Item>
          <Pill
            selected={onlyAvailable}
            onClick={() => setOnlyAvailable(!onlyAvailable)}
          >
            Available only
          </Pill>
        </Stack.Item>
      </Stack>
    </>
  );
};

const ActionDefaults = () => {
  const { act, data } = useBackend<ErpPanelData>();

  return (
    <Section title="New actions">
      <Stack wrap>
        <Stack.Item grow>
          <Field label="Speed">
            <NamedStepper
              names={data.speed_names}
              onChange={(value) => act('set_speed', { value })}
              value={data.speed}
            />
          </Field>
        </Stack.Item>
        <Stack.Item grow>
          <Field label="Force">
            <NamedStepper
              names={data.force_names}
              onChange={(value) => act('set_force', { value })}
              value={data.force}
            />
          </Field>
        </Stack.Item>
      </Stack>
      <Field label="Ends">
        <ChoiceRow
          onSelect={(value) => act('set_finish_mode', { value })}
          options={[
            { id: 'manual', name: 'When stopped' },
            { id: 'actor', name: 'When you climax' },
            { id: 'target', name: 'When they climax' },
          ]}
          selected={data.finish_mode}
        />
      </Field>
      {!!data.has_penis && (
        <Field label="Climax">
          <ChoiceRow
            onSelect={(id) => {
              if ((id === 'inside') !== !!data.climax_inside) {
                act('toggle_climax_inside');
              }
            }}
            options={[
              { id: 'inside', name: 'Inside' },
              { id: 'outside', name: 'Outside' },
            ]}
            selected={data.climax_inside ? 'inside' : 'outside'}
          />
        </Field>
      )}
      {!!data.can_knot && (
        <Field label="Knot">
          <Pill selected={!!data.use_knot} onClick={() => act('toggle_knot')}>
            {data.use_knot ? 'On' : 'Off'}
          </Pill>
        </Field>
      )}
    </Section>
  );
};

const LinkCard = (props: { link: ErpLink }) => {
  const { act, data } = useBackend<ErpPanelData>();
  const { link } = props;
  const { ref } = link;
  const own = !!link.own;

  return (
    <Box className="ErpPanel__card">
      <Stack align="center">
        <Stack.Item grow>
          <div className="ErpPanel__cardTitle">{link.name}</div>
          <div className="ErpPanel__hint">
            {own
              ? `You, with ${link.other_name}`
              : `${link.other_name}, to you`}
            {' · '}
            {getName(data.organs, link.actor_organ)}
            {' › '}
            {getName(data.organs, link.target_organ)}
          </div>
        </Stack.Item>
        <Stack.Item>
          <Button
            className="ErpPanel__stop"
            disabled={!own}
            onClick={() => act('stop_link', { ref })}
            tooltip={
              own
                ? 'End this action.'
                : 'Only the one who started this can stop it.'
            }
          >
            Stop
          </Button>
        </Stack.Item>
      </Stack>
      <Stack align="center" justify="space-between" mt={0.5} wrap>
        <Stack.Item>
          <NamedStepper
            disabled={!own}
            names={data.speed_names}
            onChange={(value) => act('set_link_speed', { ref, value })}
            value={link.speed}
          />
        </Stack.Item>
        <Stack.Item>
          <NamedStepper
            disabled={!own}
            names={data.force_names}
            onChange={(value) => act('set_link_force', { ref, value })}
            value={link.force}
          />
        </Stack.Item>
      </Stack>
      {own && (
        <ChoiceRow
          onSelect={(value) => act('set_link_finish_mode', { ref, value })}
          options={[
            { id: 'manual', name: 'Until stopped' },
            { id: 'actor', name: 'Until you climax' },
            { id: 'target', name: 'Until they climax' },
          ]}
          selected={link.finish_mode}
        />
      )}
    </Box>
  );
};

export const ActionsTab = () => {
  const { data } = useBackend<ErpPanelData>();

  return (
    <>
      {!!data.links.length && (
        <Section title="In progress">
          {data.links.map((link) => (
            <LinkCard key={link.ref} link={link} />
          ))}
        </Section>
      )}
      <ActionList />
      <ActionDefaults />
    </>
  );
};
