import { useEffect, useRef, useState } from 'react';
import { useBackend } from 'tgui/backend';
import {
  Box,
  Button,
  Dropdown,
  Input,
  Section,
  Stack,
  TextArea,
} from 'tgui-core/components';

import { ChoiceRow, Field, Pill, Stepper } from './controls';
import type { ActionFields, ErpPanelData } from './types';

const EMPTY_FIELDS: ActionFields = {
  name: '',
  description: '',
  category: 'custom',
  scope: 'partner',
  actor_organ: 'hands',
  target_organ: 'body',
  actor_arousal: 0,
  target_arousal: 1,
  actor_pain: 0,
  target_pain: 0,
  check_same_tile: false,
  require_grab: false,
  needs_toy: false,
  thrust: false,
  sound: 'none',
  message_start: '',
  message_tick: '',
  message_finish: '',
  message_climax_actor: '',
  message_climax_target: '',
};

const SCOPES = [
  { id: 'partner', name: 'Partner' },
  { id: 'self', name: 'Yourself' },
  { id: 'both', name: 'Both' },
];

const SOUNDS = [
  { id: 'none', name: 'None' },
  { id: 'slap', name: 'Slap' },
  { id: 'wet', name: 'Wet' },
  { id: 'mouth', name: 'Mouth' },
];

type NumberField =
  | 'actor_arousal'
  | 'target_arousal'
  | 'actor_pain'
  | 'target_pain';

const NUMBER_FIELDS: {
  id: NumberField;
  label: string;
  limit: 'arousal' | 'pain';
}[] = [
  { id: 'actor_arousal', label: 'Your arousal', limit: 'arousal' },
  { id: 'target_arousal', label: 'Their arousal', limit: 'arousal' },
  { id: 'actor_pain', label: 'Your pain', limit: 'pain' },
  { id: 'target_pain', label: 'Their pain', limit: 'pain' },
];

type ToggleField = 'check_same_tile' | 'require_grab' | 'needs_toy' | 'thrust';

const TOGGLE_FIELDS: { id: ToggleField; label: string }[] = [
  { id: 'check_same_tile', label: 'Same tile' },
  { id: 'require_grab', label: 'Needs a grab' },
  { id: 'needs_toy', label: 'Needs a toy' },
  { id: 'thrust', label: 'Thrust animation' },
];

type MessageField =
  | 'message_start'
  | 'message_tick'
  | 'message_finish'
  | 'message_climax_actor'
  | 'message_climax_target';

const MESSAGE_FIELDS: { id: MessageField; label: string }[] = [
  { id: 'message_start', label: 'On start' },
  { id: 'message_tick', label: 'While it lasts' },
  { id: 'message_finish', label: 'On stop' },
  { id: 'message_climax_actor', label: 'When you climax' },
  { id: 'message_climax_target', label: 'When they climax' },
];

const MESSAGE_HELP =
  '{actor} and {target} become names, {actor_their} and {target_their} become pronouns, {force} and {speed} become adverbs.';

type EditorProps = {
  actionId: string | null;
  fields: ActionFields;
  onChange: (fields: ActionFields) => void;
  onDeleted: () => void;
};

const Editor = (props: EditorProps) => {
  const { act, data } = useBackend<ErpPanelData>();
  const { actionId, fields, onChange, onDeleted } = props;
  const { limits, organs } = data;

  const set = (changes: Partial<ActionFields>) =>
    onChange({ ...fields, ...changes });

  const save = () => {
    if (actionId) {
      act('update_custom', { id: actionId, fields });
    } else {
      act('create_custom', { fields });
    }
  };

  const organOptions = organs.map((organ) => ({
    displayText: organ.name,
    value: organ.id,
  }));

  const renderPreview = (message: string) =>
    message
      .replaceAll('{actor}', data.actor_name)
      .replaceAll(
        '{target}',
        data.partner.is_self ? data.actor_name : data.partner.name,
      )
      .replaceAll(/\{(actor|target)_their\}/g, 'their')
      .replaceAll(/\{(actor|target)_them\}/g, 'them')
      .replaceAll('{force}', 'firmly')
      .replaceAll('{speed}', 'steadily');

  return (
    <Section
      title={actionId ? 'Edit action' : 'New action'}
      buttons={
        <>
          <Button disabled={!fields.name.trim()} icon="save" onClick={save}>
            {actionId ? 'Save' : 'Create'}
          </Button>
          {!!actionId && (
            <Button.Confirm
              icon="trash"
              onClick={() => {
                act('delete_custom', { id: actionId });
                onDeleted();
              }}
            >
              Delete
            </Button.Confirm>
          )}
        </>
      }
    >
      <Field label="Name">
        <Input
          fluid
          maxLength={limits.name}
          onChange={(name) => set({ name })}
          value={fields.name}
        />
      </Field>
      <Field label="Description">
        <Input
          fluid
          maxLength={limits.message}
          onChange={(description) => set({ description })}
          value={fields.description}
        />
      </Field>
      <Field label="Category">
        <ChoiceRow
          onSelect={(category) => set({ category })}
          options={data.categories}
          selected={fields.category}
        />
      </Field>
      <Field label="Used on">
        <ChoiceRow
          onSelect={(scope) => set({ scope: scope as ActionFields['scope'] })}
          options={SCOPES}
          selected={fields.scope}
        />
      </Field>
      <Field label="Your part">
        <Dropdown
          fluid
          displayText={organs.find((o) => o.id === fields.actor_organ)?.name}
          onSelected={(actor_organ) => set({ actor_organ })}
          options={organOptions}
          selected={fields.actor_organ}
        />
      </Field>
      <Field label="Their part">
        <Dropdown
          fluid
          displayText={organs.find((o) => o.id === fields.target_organ)?.name}
          onSelected={(target_organ) => set({ target_organ })}
          options={organOptions}
          selected={fields.target_organ}
        />
      </Field>
      {NUMBER_FIELDS.map((field) => (
        <Field key={field.id} label={field.label}>
          <Stepper
            format={(value) => value.toFixed(1)}
            max={limits[field.limit]}
            min={0}
            onChange={(value) => set({ [field.id]: value })}
            step={field.limit === 'pain' ? 0.5 : 0.1}
            value={fields[field.id]}
          />
        </Field>
      ))}
      <Field label="Rules">
        <Box className="ErpPanel__choices">
          {TOGGLE_FIELDS.map((field) => (
            <Pill
              key={field.id}
              selected={!!fields[field.id]}
              onClick={() => set({ [field.id]: !fields[field.id] })}
            >
              {field.label}
            </Pill>
          ))}
        </Box>
      </Field>
      <Field label="Sound">
        <ChoiceRow
          onSelect={(sound) => set({ sound })}
          options={SOUNDS}
          selected={fields.sound}
        />
      </Field>

      <Box className="ErpPanel__hint" mt={1}>
        {MESSAGE_HELP}
      </Box>
      {MESSAGE_FIELDS.map((field) => (
        <Box key={field.id} mt={0.5}>
          <div className="ErpPanel__fieldLabel">{field.label}</div>
          <TextArea
            fluid
            height="44px"
            maxLength={limits.message}
            onChange={(value) => set({ [field.id]: value })}
            value={fields[field.id]}
          />
          {!!fields[field.id] && (
            <div className="ErpPanel__preview">
              {renderPreview(fields[field.id])}
            </div>
          )}
        </Box>
      ))}
    </Section>
  );
};

export const CustomTab = () => {
  const { data } = useBackend<ErpPanelData>();
  const { actions, limits, templates } = data;
  const [actionId, setActionId] = useState<string | null>(null);
  const [fields, setFields] = useState<ActionFields>(EMPTY_FIELDS);

  const customActions = actions.filter((action) => action.custom);
  const knownIds = useRef(customActions.map((action) => action.id));
  const full = customActions.length >= limits.custom_actions;

  const open = (id: string | null, newFields: ActionFields) => {
    setActionId(id);
    setFields({ ...EMPTY_FIELDS, ...newFields });
  };

  const startNew = () => open(null, EMPTY_FIELDS);

  useEffect(() => {
    const created = customActions.find(
      (action) => !knownIds.current.includes(action.id),
    );
    knownIds.current = customActions.map((action) => action.id);
    if (created?.fields && !actionId) {
      open(created.id, created.fields);
    }
  }, [customActions.length]);

  const templateOptions = actions
    .filter((action) => !action.custom && templates[action.id])
    .map((action) => ({ displayText: action.name, value: action.id }));

  return (
    <>
      <Section
        title={`Your actions (${customActions.length}/${limits.custom_actions})`}
      >
        <Box className="ErpPanel__choices">
          <Pill selected={!actionId} onClick={startNew}>
            + New
          </Pill>
          {customActions.map((action) => (
            <Pill
              key={action.id}
              selected={actionId === action.id}
              onClick={() => action.fields && open(action.id, action.fields)}
            >
              {action.name}
            </Pill>
          ))}
        </Box>
        {!actionId && (
          <Stack align="center" mt={0.5}>
            <Stack.Item className="ErpPanel__fieldLabel">Copy from</Stack.Item>
            <Stack.Item grow>
              <Dropdown
                fluid
                searchInput
                onSelected={(id) => open(null, templates[id])}
                options={templateOptions}
                placeholder="An existing action..."
                selected={null}
              />
            </Stack.Item>
          </Stack>
        )}
      </Section>
      {full && !actionId ? (
        <Box className="ErpPanel__warning">
          You have reached the limit. Delete an action to make a new one.
        </Box>
      ) : (
        <Editor
          actionId={actionId}
          fields={fields}
          onChange={setFields}
          onDeleted={startNew}
        />
      )}
    </>
  );
};
