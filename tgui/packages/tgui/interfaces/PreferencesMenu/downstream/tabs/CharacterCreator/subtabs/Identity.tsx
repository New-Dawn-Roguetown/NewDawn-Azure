// [NEW-DAWN-ADD] - TAT
import { useBackend } from 'tgui/backend';
import { Button, Section, Stack } from 'tgui-core/components';
// [/NEW-DAWN-ADD]

export const SubtabIdentityDownstreamPaneLeft = () => {
  // Suggested format:
  // return (
  //   <>
  //     <Stack.Item>
  //       <MyCardHere />
  //     </Stack.Item>
  //     <Stack.Item>
  //       <MyCardHere2 />
  //     </Stack.Item>
  //   </>
  // )

  return null;
};

export const SubtabIdentityDownstreamPaneRight = () => {
  // Suggested format:
  // return (
  //   <>
  //     <Stack.Item>
  //       <MyCardHere />
  //     </Stack.Item>
  //     <Stack.Item>
  //       <MyCardHere2 />
  //     </Stack.Item>
  //   </>
  // )

  // [NEW-DAWN-EDIT] - TAT
  // return null; // NEW-DAWN-EDIT - ORIGINAL
  const { act } = useBackend();

  return (
    <Stack.Item>
      <Section title="TAT">
        <Button fluid icon="scroll" onClick={() => act('open_tat_build')}>
          Open TAT Build
        </Button>
      </Section>
    </Stack.Item>
  );
  // [/NEW-DAWN-EDIT]
};
