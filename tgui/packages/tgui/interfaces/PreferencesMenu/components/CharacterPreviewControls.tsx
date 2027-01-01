import { useBackendStrict } from 'tgui/backend';
import { Button, Stack } from 'tgui-core/components';

export const EMBEDDED_PREVIEW: boolean = false;

export const CharacterPreviewControls = () => {
  const { act } = useBackendStrict();

  return (
    <Stack.Item>
      <Stack>
        <Stack.Item grow>
          <Button
            fluid
            icon="eye"
            tooltip="Show or refresh the character preview window"
            onClick={() => act('show_character_preview')}
          >
            Preview
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Button
            icon="rotate-right"
            tooltip="Rotate"
            onClick={() => act('rotate_character_preview')}
          />
        </Stack.Item>
        <Stack.Item>
          <Button
            icon="maximize"
            tooltip="Change grid size"
            onClick={() => act('cycle_preview_size')}
          />
        </Stack.Item>
      </Stack>
    </Stack.Item>
  );
};
