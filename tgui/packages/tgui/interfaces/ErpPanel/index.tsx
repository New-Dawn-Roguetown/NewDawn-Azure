import { type ComponentType, useState } from 'react';
import { Window } from 'tgui/layouts';
import { Stack, Tabs } from 'tgui-core/components';

import { ActionsTab } from './ActionsTab';
import { BodyTab } from './BodyTab';
import { CustomTab } from './CustomTab';
import { Header } from './Header';
import { KinksTab } from './KinksTab';

const TABS: { component: ComponentType; id: string; name: string }[] = [
  { id: 'actions', name: 'Actions', component: ActionsTab },
  { id: 'body', name: 'Body', component: BodyTab },
  { id: 'kinks', name: 'Preferences', component: KinksTab },
  { id: 'custom', name: 'Custom', component: CustomTab },
];

export const ErpPanel = () => {
  const [activeId, setActiveId] = useState(TABS[0].id);
  const active = TABS.find((tab) => tab.id === activeId) ?? TABS[0];
  const ActiveTab = active.component;

  return (
    <Window height={780} theme="new_dawn_carnal" width={600}>
      <Window.Content className="ErpPanel">
        <Stack fill vertical>
          <Stack.Item>
            <Header />
          </Stack.Item>
          <Stack.Item>
            <Tabs fluid textAlign="center">
              {TABS.map((tab) => (
                <Tabs.Tab
                  key={tab.id}
                  onClick={() => setActiveId(tab.id)}
                  selected={tab.id === active.id}
                >
                  {tab.name}
                </Tabs.Tab>
              ))}
            </Tabs>
          </Stack.Item>
          <Stack.Item grow className="ErpPanel__body">
            <ActiveTab />
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
