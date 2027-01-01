import type { BooleanLike } from 'tgui-core/react';

export type FinishMode = 'manual' | 'actor' | 'target';
export type ErectMode = 'auto' | 'none' | 'partial' | 'hard';
export type Scope = 'partner' | 'self' | 'both';

export type NamedEntry = {
  id: string;
  name: string;
};

export type ActionFields = {
  name: string;
  description: string;
  category: string;
  scope: Scope;
  actor_organ: string;
  target_organ: string;
  actor_arousal: number;
  target_arousal: number;
  actor_pain: number;
  target_pain: number;
  check_same_tile: BooleanLike;
  require_grab: BooleanLike;
  needs_toy: BooleanLike;
  thrust: BooleanLike;
  sound: string;
  message_start: string;
  message_tick: string;
  message_finish: string;
  message_climax_actor: string;
  message_climax_target: string;
};

export type ErpAction = {
  id: string;
  name: string;
  description: string;
  category: string;
  actor_organ: string;
  target_organ: string;
  needs_grab: BooleanLike;
  needs_toy: BooleanLike;
  same_tile: BooleanLike;
  custom: BooleanLike;
  fields?: ActionFields;
};

export type Partner = {
  ref: string;
  name: string;
  is_self: BooleanLike;
  arousal: number | null;
  yielding: BooleanLike;
  yielded_to: BooleanLike;
};

export type OrganSlots = {
  id: string;
  free: number;
  total: number;
};

export type BodyOrgan = {
  id: string;
  has_sensitivity: BooleanLike;
  sensitivity: number;
  soreness: number;
  can_be_filled: BooleanLike;
  fullness: number;
  spill: BooleanLike;
};

export type ErpLink = {
  ref: string;
  action: string;
  name: string;
  own: BooleanLike;
  other_name: string;
  actor_organ: string;
  target_organ: string;
  speed: number;
  force: number;
  finish_mode: FinishMode;
};

export type Kink = {
  id: string;
  name: string;
  description: string;
  value: number;
  partner_value: number | null;
};

export type ErpPanelData = {
  organs: NamedEntry[];
  categories: NamedEntry[];
  actions: ErpAction[];
  templates: Record<string, ActionFields>;
  speed_names: string[];
  force_names: string[];
  limits: {
    custom_actions: number;
    name: number;
    message: number;
    arousal: number;
    pain: number;
    sensitivity: number;
  };

  actor_name: string;
  arousal: number;
  frozen: BooleanLike;
  partner: Partner;
  partners: { ref: string; name: string }[];
  block_reason: string | null;
  speed: number;
  force: number;
  finish_mode: FinishMode;
  hidden: BooleanLike;
  moaning: BooleanLike;
  has_penis: BooleanLike;
  climax_inside: BooleanLike;
  erect_mode: ErectMode;
  can_knot: BooleanLike;
  use_knot: BooleanLike;
  lying: BooleanLike;
  action_states: Record<string, string>;
  links: ErpLink[];
  favourites: string[];
  actor_organs: OrganSlots[];
  partner_organs: OrganSlots[];
  body: BodyOrgan[];
  kinks: Kink[];
};
